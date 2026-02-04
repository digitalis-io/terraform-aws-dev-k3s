# K3s Deployment with Elastic IP
#
# This example deploys a K3s instance with an Elastic IP for a persistent
# public IP address that survives instance stops/starts.

terraform {
  required_version = ">= 1.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.region
}

# Deploy K3s with Elastic IP
module "k3s" {
  source = "../../"

  # Required: Unique name for this deployment
  name = var.name

  # Required: Network configuration
  vpc_id    = var.vpc_id
  subnet_id = var.subnet_id

  # Required: SSH key for access
  key_name = var.key_name

  # Enable Elastic IP for persistent public address
  enable_eip = true

  # Enable termination protection for stability
  enable_termination_protection = true

  # Optional: Restrict access to specific CIDRs
  api_allowed_cidr_blocks = var.allowed_cidr_blocks
  ssh_allowed_cidr_blocks = var.allowed_cidr_blocks

  # Optional: Customize naming
  project_name = "k3s-eip"
  environment  = "dev"

  tags = {
    Purpose = "Development K3s cluster with static IP"
  }
}

# Variables
variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "name" {
  description = "Unique name for this K3s deployment"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where K3s will be deployed"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID for the K3s instance"
  type        = string
}

variable "key_name" {
  description = "Name of the SSH key pair"
  type        = string
}

variable "allowed_cidr_blocks" {
  description = "CIDR blocks allowed to access the instance"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

# Outputs
output "instance_id" {
  description = "EC2 instance ID"
  value       = module.k3s.instance_id
}

output "elastic_ip" {
  description = "Elastic IP address (persistent)"
  value       = module.k3s.instance_public_ip
}

output "ssh_command" {
  description = "SSH command to connect to the instance"
  value       = module.k3s.ssh_command
}

output "kubernetes_api_url" {
  description = "Kubernetes API URL"
  value       = module.k3s.kubernetes_api_url
}

output "next_steps" {
  description = "Post-deployment instructions"
  value       = module.k3s.next_steps
}
