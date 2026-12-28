# Terraform AWS Production-Style Infrastructure

A modular AWS infrastructure project built using Terraform. This project demonstrates reusable modules, environment separation, remote state management, network segmentation, security groups, and EC2 deployment.

## Deployment Status

- Dev: Deployed and verified.
- QA: Initialized, validated and planned; not applied.
- Prod: Initialized, validated and planned; not applied.

## Architecture

See [Architecture Documentation](docs/architecture.md).

## Technology Stack

- Terraform 1.17.3
- AWS EC2
- AWS VPC
- Public and private subnets
- Internet Gateway and route tables
- AWS Security Groups
- Amazon Linux 2023
- Nginx
- Amazon S3 remote state
- Terraform native state locking

## Project Structure

```text
.
├── docs/
├── environments/
│   ├── dev/
│   ├── qa/
│   └── prod/
├── modules/
│   ├── networking/
│   ├── security/
│   └── ec2/
├── scripts/
├── provider.tf
├── versions.tf
└── README.md