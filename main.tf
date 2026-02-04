# ---------------------------------------------------------------------------------------------------------------------
# Local Values
# ---------------------------------------------------------------------------------------------------------------------

locals {
  # Include name in prefix to ensure uniqueness across multiple deployments
  name_prefix = "${var.project_name}-${var.environment}-${var.name}"

  # Map architecture variable to AWS AMI architecture values
  ami_architecture = var.architecture == "amd64" ? "x86_64" : "arm64"

  common_tags = merge(
    {
      Name        = var.name
      Project     = var.project_name
      Environment = var.environment
      ManagedBy   = "terraform"
    },
    var.tags
  )
}

# ---------------------------------------------------------------------------------------------------------------------
# Data Sources
# ---------------------------------------------------------------------------------------------------------------------

data "aws_ami" "k3s" {
  most_recent = true

  filter {
    name   = "name"
    values = ["digitalis-kube*"]
  }

  filter {
    name   = "architecture"
    values = [local.ami_architecture]
  }

  filter {
    name   = "state"
    values = ["available"]
  }

  owners = ["aws-marketplace", "679593333241"]
}

# ---------------------------------------------------------------------------------------------------------------------
# Security Group
# ---------------------------------------------------------------------------------------------------------------------

resource "aws_security_group" "k3s" {
  name        = "${local.name_prefix}-k3s-sg"
  description = "Security group for K3s Kubernetes cluster"
  vpc_id      = var.vpc_id

  # Setup Wizard (9443) - required for first-time kubeconfig download
  ingress {
    description = "K3s Setup Wizard"
    from_port   = 9443
    to_port     = 9443
    protocol    = "tcp"
    cidr_blocks = var.api_allowed_cidr_blocks
  }

  # HTTPS (443)
  ingress {
    description = "HTTPS access"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = var.api_allowed_cidr_blocks
  }

  # Kubernetes API Server (6443)
  ingress {
    description = "Kubernetes API Server"
    from_port   = 6443
    to_port     = 6443
    protocol    = "tcp"
    cidr_blocks = var.api_allowed_cidr_blocks
  }

  # Allow all outbound traffic
  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(local.common_tags, {
    Name = "${local.name_prefix}-k3s-sg"
  })
}

# SSH access (conditional)
resource "aws_security_group_rule" "ssh" {
  count = var.enable_ssh_access ? 1 : 0

  type              = "ingress"
  from_port         = 22
  to_port           = 22
  protocol          = "tcp"
  cidr_blocks       = var.ssh_allowed_cidr_blocks
  security_group_id = aws_security_group.k3s.id
  description       = "SSH access"
}

# ---------------------------------------------------------------------------------------------------------------------
# EC2 Instance
# ---------------------------------------------------------------------------------------------------------------------

resource "aws_instance" "k3s" {
  ami           = data.aws_ami.k3s.id
  instance_type = var.instance_type
  key_name      = var.key_name
  subnet_id     = var.subnet_id

  vpc_security_group_ids      = [aws_security_group.k3s.id]
  associate_public_ip_address = var.associate_public_ip_address

  disable_api_termination = var.enable_termination_protection

  root_block_device {
    volume_size           = var.root_volume_size
    volume_type           = "gp3"
    delete_on_termination = true
    encrypted             = true
  }

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 2
  }

  tags = merge(local.common_tags, {
    Name = "${local.name_prefix}-k3s"
  })

  volume_tags = merge(local.common_tags, {
    Name = "${local.name_prefix}-k3s-root"
  })
}

# ---------------------------------------------------------------------------------------------------------------------
# Elastic IP (Optional)
# ---------------------------------------------------------------------------------------------------------------------

resource "aws_eip" "k3s" {
  count = var.enable_eip ? 1 : 0

  instance = aws_instance.k3s.id
  domain   = "vpc"

  tags = merge(local.common_tags, {
    Name = "${local.name_prefix}-k3s-eip"
  })

  depends_on = [aws_instance.k3s]
}
