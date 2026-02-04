# K3s on ARM64 (Graviton) Example

This example deploys a K3s instance on AWS Graviton processors (ARM64 architecture), offering better price/performance ratio compared to x86 instances.

## When to Use

- You want to reduce costs (Graviton instances are ~20% cheaper)
- You're developing ARM-native applications
- You want better energy efficiency
- Your workloads are compatible with ARM64

## Graviton Instance Types

| Instance Type | vCPUs | Memory | Use Case |
|---------------|-------|--------|----------|
| `t4g.micro` | 2 | 1 GB | Minimal testing |
| `t4g.small` | 2 | 2 GB | Light development |
| `t4g.medium` | 2 | 4 GB | Standard dev (default) |
| `t4g.large` | 2 | 8 GB | Larger workloads |
| `m6g.medium` | 1 | 4 GB | Compute-optimized |
| `m6g.large` | 2 | 8 GB | Production-like |

## Usage

1. Create a `terraform.tfvars` file with your values:

   ```hcl
   region    = "us-east-1"
   vpc_id    = "vpc-xxxxxxxxx"
   subnet_id = "subnet-xxxxxxxx"
   key_name  = "my-ssh-key"
   ```

2. Initialize and apply:

   ```bash
   terraform init
   terraform apply
   ```

3. Verify the architecture:

   ```bash
   terraform output ami_architecture
   # Should output: arm64
   ```

## Container Image Compatibility

When running workloads on ARM64, ensure your container images support the `linux/arm64` platform. Most popular images now provide multi-arch support.

## Inputs

| Name | Description | Type | Required |
|------|-------------|------|----------|
| `region` | AWS region | `string` | No (default: us-east-1) |
| `vpc_id` | VPC ID for deployment | `string` | Yes |
| `subnet_id` | Subnet ID for the instance | `string` | Yes |
| `key_name` | EC2 key pair name | `string` | Yes |

## Outputs

| Name | Description |
|------|-------------|
| `instance_id` | EC2 instance ID |
| `instance_public_ip` | Public IP address |
| `ami_architecture` | AMI architecture (arm64) |
| `ssh_command` | Ready-to-use SSH command |
| `next_steps` | Post-deployment instructions |
