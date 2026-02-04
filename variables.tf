# ---------------------------------------------------------------------------------------------------------------------
# General Configuration
# ---------------------------------------------------------------------------------------------------------------------

variable "name" {
  description = "Unique name for this K3s deployment. Used in resource names to allow multiple deployments."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9][a-z0-9-]*[a-z0-9]$", var.name)) && length(var.name) >= 3 && length(var.name) <= 32
    error_message = "Name must be 3-32 characters, lowercase alphanumeric with hyphens, and cannot start or end with a hyphen."
  }
}

variable "project_name" {
  description = "Project name used as a prefix for resource names."
  type        = string
  default     = "digitalis"
}

variable "environment" {
  description = "Environment name (e.g., dev, staging, prod)."
  type        = string
  default     = "dev"
}

variable "tags" {
  description = "A map of additional tags to apply to all created resources."
  type        = map(string)
  default     = {}
}

# ---------------------------------------------------------------------------------------------------------------------
# Network Configuration
# ---------------------------------------------------------------------------------------------------------------------

variable "vpc_id" {
  description = "VPC ID where the security group will be created."
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID where the K3s instance will be launched."
  type        = string
}

variable "api_allowed_cidr_blocks" {
  description = "List of CIDR blocks allowed to access the Kubernetes API and setup wizard (ports 443, 6443, 9443)."
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "ssh_allowed_cidr_blocks" {
  description = "List of CIDR blocks allowed SSH access (port 22). Only used if enable_ssh_access is true."
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

# ---------------------------------------------------------------------------------------------------------------------
# Instance Configuration
# ---------------------------------------------------------------------------------------------------------------------

variable "instance_type" {
  description = "EC2 instance type for the K3s node. Use t3/m5/c5 for amd64 or t4g/m6g/c6g for arm64."
  type        = string
  default     = "t3.medium"
}

variable "architecture" {
  description = "CPU architecture: amd64 (x86_64) or arm64. Must match the instance type family."
  type        = string
  default     = "amd64"

  validation {
    condition     = contains(["amd64", "arm64"], var.architecture)
    error_message = "Architecture must be either 'amd64' or 'arm64'."
  }
}

variable "key_name" {
  description = "Name of an existing EC2 key pair for SSH access."
  type        = string
}

variable "root_volume_size" {
  description = "Size of the root EBS volume in GB."
  type        = number
  default     = 30
}

variable "associate_public_ip_address" {
  description = "Associate a public IP address with the instance. Set to false if using a private subnet with NAT."
  type        = bool
  default     = true
}

# ---------------------------------------------------------------------------------------------------------------------
# Security Configuration
# ---------------------------------------------------------------------------------------------------------------------

variable "enable_termination_protection" {
  description = "Enable termination protection on the EC2 instance to prevent accidental deletion."
  type        = bool
  default     = false
}

variable "enable_eip" {
  description = "Assign an Elastic IP to the instance for a static public IP address."
  type        = bool
  default     = false
}

variable "enable_ssh_access" {
  description = "Enable SSH access (port 22) in the security group."
  type        = bool
  default     = true
}
