# K3s with Elastic IP Example

This example deploys a K3s instance with an Elastic IP, providing a persistent public IP address that survives instance stops and starts.

## When to Use

- You need a stable IP address for DNS records
- You want the same IP after stopping/starting the instance
- You're setting up a semi-permanent development environment

## Usage

1. Create a `terraform.tfvars` file with your values:

   ```hcl
   region              = "us-east-1"
   vpc_id              = "vpc-xxxxxxxxx"
   subnet_id           = "subnet-xxxxxxxx"
   key_name            = "my-ssh-key"
   allowed_cidr_blocks = ["YOUR_IP/32"]  # Restrict to your IP
   ```

2. Initialize and apply:

   ```bash
   terraform init
   terraform apply
   ```

3. The Elastic IP is shown in the `elastic_ip` output:

   ```bash
   terraform output elastic_ip
   ```

## Cost Note

Elastic IPs are free while attached to a running instance. However, AWS charges for EIPs that are allocated but not associated with a running instance.

## Inputs

| Name | Description | Type | Required |
|------|-------------|------|----------|
| `region` | AWS region | `string` | No (default: us-east-1) |
| `vpc_id` | VPC ID for deployment | `string` | Yes |
| `subnet_id` | Subnet ID for the instance | `string` | Yes |
| `key_name` | EC2 key pair name | `string` | Yes |
| `allowed_cidr_blocks` | CIDRs allowed to access | `list(string)` | No (default: 0.0.0.0/0) |

## Outputs

| Name | Description |
|------|-------------|
| `instance_id` | EC2 instance ID |
| `elastic_ip` | Elastic IP address |
| `ssh_command` | Ready-to-use SSH command |
| `kubernetes_api_url` | Kubernetes API URL |
| `next_steps` | Post-deployment instructions |
