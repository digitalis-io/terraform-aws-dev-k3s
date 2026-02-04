# Simple K3s Example

This example deploys a single K3s instance with minimal configuration, suitable for development and testing.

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

3. After deployment, access the setup wizard to download your kubeconfig:

   ```bash
   # Get the setup wizard URL
   terraform output -raw setup_wizard_url
   # Open this URL in your browser (accept the self-signed certificate warning)
   ```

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
| `setup_wizard_url` | URL to access the setup wizard |
| `ssh_command` | Ready-to-use SSH command |
| `next_steps` | Post-deployment instructions |
