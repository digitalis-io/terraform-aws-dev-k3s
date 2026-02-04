# Examples

This directory contains examples demonstrating different deployment scenarios for the K3s Terraform module.

## Available Examples

| Example | Description |
|---------|-------------|
| [simple](./simple/) | Basic deployment with minimal configuration |
| [with-eip](./with-eip/) | Deployment with Elastic IP for persistent public address |
| [arm64](./arm64/) | Deployment on ARM64 (Graviton) for cost savings |

## Quick Start

1. Choose an example and navigate to its directory:

   ```bash
   cd examples/simple
   ```

2. Create a `terraform.tfvars` file with your values:

   ```hcl
   name      = "my-k3s-cluster"
   vpc_id    = "vpc-xxxxxxxxx"
   subnet_id = "subnet-xxxxxxxx"
   key_name  = "my-ssh-key"
   ```

3. Initialize and apply:

   ```bash
   terraform init
   terraform apply
   ```

4. After deployment, access the setup wizard to download your kubeconfig:

   ```bash
   # Get the setup wizard URL
   terraform output -raw setup_wizard_url
   # Open in browser, download kubeconfig, then:
   export KUBECONFIG=~/Downloads/kubeconfig
   kubectl get nodes
   ```

## Multiple Deployments

The `name` variable ensures resource names are unique, allowing you to deploy multiple K3s clusters in the same AWS account/region:

```hcl
# First cluster
module "k3s_dev" {
  source = "github.com/digitalis-io/terraform-aws-dev-k3s"
  name   = "dev-cluster"
  # ... other variables
}

# Second cluster
module "k3s_test" {
  source = "github.com/digitalis-io/terraform-aws-dev-k3s"
  name   = "test-cluster"
  # ... other variables
}
```

## Cleanup

To destroy the resources:

```bash
terraform destroy
```

## Notes

- All examples require an existing VPC and subnet
- An EC2 key pair must exist in the target region
- The default AMI comes from AWS Marketplace (subscription may be required)
- The `name` must be unique across deployments (3-32 chars, lowercase alphanumeric with hyphens)
