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

### Screenshot 1

![Project 18 lab evidence 1](./screenshots/image%2820261207-224411%29.webp)

### Screenshot 2

![Project 18 lab evidence 2](./screenshots/image%2820261207-225653%29.webp)

### Screenshot 3

![Project 18 lab evidence 3](./screenshots/image%2820261207-231317%29.webp)

### Screenshot 4

![Project 18 lab evidence 4](./screenshots/image%2820261207-231557%29.png)

### Screenshot 5

![Project 18 lab evidence 5](./screenshots/image%2820261207-234829%29.webp)
