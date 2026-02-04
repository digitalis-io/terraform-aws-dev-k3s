# Contributing to K3s Development Environment Terraform Module

Thank you for your interest in contributing. This guide explains how to get started.

## Getting Started

1. Fork the repository
2. Clone your fork locally
3. Create a feature branch: `git checkout -b my-feature`

## Development

### Prerequisites

- [Terraform](https://www.terraform.io/downloads) >= 1.0
- [pre-commit](https://pre-commit.com/) for running validation hooks
- An AWS account for testing (optional)

### Setup

Install pre-commit hooks:

```bash
pre-commit install
```

### Code Standards

- Run `terraform fmt` before every commit
- Run `terraform validate` to check syntax
- All variables must have a `description` and `type`
- All outputs must have a `description`
- Use `snake_case` for all resource, variable, and output names
- Prefix boolean variables with `enable_`, `is_`, or `disable_`
- Mark sensitive values with `sensitive = true`

### Testing Your Changes

```bash
terraform fmt -check
terraform init
terraform validate
terraform plan -var-file=terraform.tfvars.example
```

## Submitting Changes

1. Ensure all checks above pass
2. Update `terraform.tfvars.example` if you added new variables
3. Update examples in `examples/` if adding user-facing features
4. Update `README.md` if the change affects inputs, outputs, or behaviour
5. Submit a pull request with a clear description of the change

## Reporting Issues

Use [GitHub Issues](../../issues) for bug reports and feature requests. Include:

- Terraform version (`terraform version`)
- Module version or commit
- Relevant configuration (redact secrets)
- Expected vs actual behaviour
- Error messages or logs

## License

By contributing, you agree that your contributions will be licensed under the [Apache 2.0 License](LICENSE).
