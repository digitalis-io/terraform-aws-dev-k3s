# K3s Deployment on ARM64 (Graviton)
#
# This example deploys a K3s instance on AWS Graviton (ARM64) processors
# for better price/performance ratio.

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

# Deploy K3s on ARM64 Graviton instance
module "k3s" {
  source = "../../"

  # Required: Unique name for this deployment
  name = var.name

  # Required: Network configuration
  vpc_id    = var.vpc_id
  subnet_id = var.subnet_id

  # Required: SSH key for access
  key_name = var.key_name

  # ARM64 configuration
  architecture  = "arm64"
  instance_type = "t4g.medium" # Graviton instance type

  # Optional: Customize naming
  project_name = "k3s-arm64"
  environment  = "dev"

  tags = {
    Architecture = "arm64"
    Purpose      = "Development K3s cluster on Graviton"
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

# Outputs
output "instance_id" {
  description = "EC2 instance ID"
  value       = module.k3s.instance_id
}

output "instance_public_ip" {
  description = "Public IP address of the K3s instance"
  value       = module.k3s.instance_public_ip
}

output "ami_architecture" {
  description = "AMI architecture (should be arm64)"
  value       = module.k3s.ami_architecture
}

output "ssh_command" {
  description = "SSH command to connect to the instance"
  value       = module.k3s.ssh_command
}

output "next_steps" {
  description = "Post-deployment instructions"
  value       = module.k3s.next_steps
}
