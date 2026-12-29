# CyberArk PAMonCloud Controller Release Notes
The PAMonCloud Controller Terraform module deploys a controller node with preinstalled required software to use PAMonCloud BYOI solution.

## [PAMonCloud Controller v1.4.0] (28.12.2026)

### Fixed
- First boot installs the controller's tools again. HashiCorp replaced its package signing key on 10 September 2026, so setup installed nothing, although `terraform apply` succeeded. Controllers created from v1.3.0 since then have no Packer, Ansible, Azure CLI or BYOI files: deploy them again with this version.
- The controller's public IP uses the Standard SKU. Azure retired Basic SKU public IPs on 30 September 2025.

### Changed
- The default `vm_size` is `Standard_B2s_v2` (was `Standard_D2s_v3`).

### Security
- The VM SSH private key is written with `local_sensitive_file` instead of `local_file`, so plan and show output no longer print it. The key is still in the Terraform state; see "State backend security" in the README.

### Upgrade notes
- Do not upgrade an existing controller in place: Azure does not allow the public IP to change SKU while it is attached. Copy your files off the controller, run `terraform destroy` with your current version, then deploy this version.

## [PAMonCloud Controller v1.0.0] (1.3.2025)

### Added
- First Release of PAMonCloud Controller. This release of the PAMonCloud controller node deployment tool includes everything you need to run PAMonCloud BYOI.