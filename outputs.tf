# ---------------------------------------------------------------------------------------------------------------------
# Cluster Identity
# ---------------------------------------------------------------------------------------------------------------------

output "name" {
  description = "Name of this K3s deployment."
  value       = var.name
}

output "name_prefix" {
  description = "Resource name prefix used for all created resources."
  value       = local.name_prefix
}

# ---------------------------------------------------------------------------------------------------------------------
# Instance Outputs
# ---------------------------------------------------------------------------------------------------------------------

output "instance_id" {
  description = "ID of the EC2 instance."
  value       = aws_instance.k3s.id
}

output "instance_arn" {
  description = "ARN of the EC2 instance."
  value       = aws_instance.k3s.arn
}

output "instance_public_ip" {
  description = "Public IP address of the EC2 instance. Returns the EIP if enable_eip is true."
  value       = var.enable_eip ? aws_eip.k3s[0].public_ip : aws_instance.k3s.public_ip
}

output "instance_private_ip" {
  description = "Private IP address of the EC2 instance."
  value       = aws_instance.k3s.private_ip
}

# ---------------------------------------------------------------------------------------------------------------------
# Security Group Outputs
# ---------------------------------------------------------------------------------------------------------------------

output "security_group_id" {
  description = "ID of the security group created for the K3s instance."
  value       = aws_security_group.k3s.id
}

output "security_group_arn" {
  description = "ARN of the security group created for the K3s instance."
  value       = aws_security_group.k3s.arn
}

# ---------------------------------------------------------------------------------------------------------------------
# AMI Outputs
# ---------------------------------------------------------------------------------------------------------------------

output "ami_id" {
  description = "ID of the Digitalis K3s marketplace AMI used."
  value       = data.aws_ami.k3s.id
}

output "ami_name" {
  description = "Name of the Digitalis K3s marketplace AMI used."
  value       = data.aws_ami.k3s.name
}

output "ami_architecture" {
  description = "Architecture of the AMI (x86_64 or arm64)."
  value       = data.aws_ami.k3s.architecture
}

# ---------------------------------------------------------------------------------------------------------------------
# Setup Wizard Output
# ---------------------------------------------------------------------------------------------------------------------

output "setup_wizard_url" {
  description = "URL to access the K3s setup wizard for downloading kubeconfig (HTTPS on port 9443)."
  value       = "https://${var.enable_eip ? aws_eip.k3s[0].public_ip : aws_instance.k3s.public_ip}:9443"
}

# ---------------------------------------------------------------------------------------------------------------------
# Helper Outputs
# ---------------------------------------------------------------------------------------------------------------------

output "ssh_command" {
  description = "SSH command to connect to the K3s instance."
  value       = "ssh -i <path-to-key.pem> ubuntu@${var.enable_eip ? aws_eip.k3s[0].public_ip : aws_instance.k3s.public_ip}"
}

output "kubernetes_api_url" {
  description = "URL to access the Kubernetes API server."
  value       = "https://${var.enable_eip ? aws_eip.k3s[0].public_ip : aws_instance.k3s.public_ip}:6443"
}

# ---------------------------------------------------------------------------------------------------------------------
# Next Steps Output
# ---------------------------------------------------------------------------------------------------------------------

output "next_steps" {
  description = "Post-deployment instructions for accessing and configuring the K3s cluster."
  value       = <<-EOT
    ============================================================
    K3s Deployment Complete - ${var.name}
    ============================================================

    CLUSTER DETAILS:
    ----------------
    Cluster Name: ${var.name}
    Instance ID:  ${aws_instance.k3s.id}
    Public IP:    ${var.enable_eip ? aws_eip.k3s[0].public_ip : aws_instance.k3s.public_ip}
    Private IP:   ${aws_instance.k3s.private_ip}
    Architecture: ${data.aws_ami.k3s.architecture}

    STEP 1: Access the Setup Wizard
    -------------------------------
    Open the setup wizard in your browser:

    https://${var.enable_eip ? aws_eip.k3s[0].public_ip : aws_instance.k3s.public_ip}:9443

    Download your kubeconfig and credentials from the wizard.

    NOTE: The wizard uses a self-signed certificate. Accept the
    browser warning to proceed.

    STEP 2: Connect with kubectl
    ----------------------------
    export KUBECONFIG=~/Downloads/kubeconfig
    kubectl get nodes

    KUBERNETES API:
    ---------------
    API URL: https://${var.enable_eip ? aws_eip.k3s[0].public_ip : aws_instance.k3s.public_ip}:6443

    SSH ACCESS (Optional):
    ----------------------
    ssh -i <path-to-key.pem> ubuntu@${var.enable_eip ? aws_eip.k3s[0].public_ip : aws_instance.k3s.public_ip}

    IMPORTANT NOTES:
    ----------------
    - Download and save your kubeconfig before locking the wizard
    - K3s uses a self-signed certificate; accept browser warnings
    - Replace <path-to-key.pem> with your SSH private key path

    ============================================================
  EOT
}
