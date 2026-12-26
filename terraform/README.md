
# Terraform – AWS Infrastructure

## Overview
This folder contains Terraform configuration files used to provision AWS networking infrastructure for the Hotstar DevSecOps project.

## AWS Services Used
- Amazon VPC
- Public Subnet
- Internet Gateway
- Route Table

## Terraform Files

| File | Purpose |
|---|---|
| provider.tf | Configures AWS provider |
| variables.tf | Defines reusable variables |
| vpc.tf | Creates VPC and networking resources |
| outputs.tf | Displays resource information |

## Prerequisites
- AWS Account
- AWS CLI
- Terraform
- Configured AWS credentials

## Deployment Commands

Initialize Terraform:

terraform init

Validate configuration:

terraform validate

Review infrastructure changes:

terraform plan

Create infrastructure:

terraform apply

View outputs:

terraform output

Destroy infrastructure when no longer needed:

terraform destroy

## Security
- Do not hardcode AWS access keys.
- Use IAM roles or secure AWS CLI credentials.
- Never upload Terraform state files or secret variables to GitHub.
