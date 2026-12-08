# Project 18 · Microsoft 365 Terraform Lab

This lab uses Terraform to define Microsoft Entra ID groups for a Microsoft 365 environment. A GitHub Actions workflow checks the Terraform configuration on each push.

## Repository layout

- `groups.tf` contains the group definitions.
- `main.tf` and `versions.tf` contain the rest of the Terraform configuration.
- `.terraform.lock.hcl` records the selected provider versions and checksums.
- `.github/workflows/terraform.yml` runs the Terraform checks.

## Automated checks

```shell
terraform fmt -check -recursive
terraform init -backend=false -input=false
terraform validate
```

The workflow checks formatting, initializes Terraform without configuring a backend, and validates the configuration. The validation job passed and reported `Success! The configuration is valid.` The workflow runs configuration checks only.

## Evidence

[Successful GitHub Actions run](https://github.com/Hallmario912/Project-18-M365-Terraform/actions/runs/47946412126) · [Lab screenshots](./screenshots/)