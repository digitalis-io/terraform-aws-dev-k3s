# Changelog

All notable changes to this module are documented here.

This project follows [Semantic Versioning](https://semver.org/).

## [Unreleased]

### Added

- Multi-architecture support (AMD64 and ARM64/Graviton instances)
- Optional Elastic IP assignment (`enable_eip` variable)
- Termination protection option (`enable_termination_protection` variable)
- Configurable SSH access (`enable_ssh_access` variable)
- Separate CIDR controls for API and SSH access
- Comprehensive tagging support with `project_name`, `environment`, and custom `tags`
- Helper outputs: `ssh_command`, `setup_wizard_url`, `kubernetes_api_url`
- Detailed `next_steps` output with post-deployment instructions
- CONTRIBUTING.md with development guidelines
- SECURITY.md with vulnerability reporting policy
- Pre-commit hooks configuration for code quality
- Consolidated GitHub Actions workflow

### Changed

- Refactored module to follow Digitalis Terraform module standards
- Renamed resources for consistency (`aws_instance.k3s`, `aws_security_group.k3s`)
- Improved variable organization with logical groupings
- Enhanced README with badges, examples table, and detailed documentation
- Security group SSH rule now conditional based on `enable_ssh_access`

### Security

- IMDSv2 enforced by default (`http_tokens = "required"`)
- Encrypted EBS root volume (gp3)
- SSH access configurable and can be disabled entirely

## [0.1.0] - Initial Release

### Added

- Single-node K3s deployment using Digitalis marketplace AMI
- Security group with Kubernetes API ports (443, 6443, 9443)
- Encrypted gp3 root volume
- IMDSv2 enforcement
- Basic outputs for instance details
