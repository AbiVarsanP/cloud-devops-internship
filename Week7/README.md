# Week 7 – Terraform Infrastructure as Code

## Overview

This week focuses on learning **Terraform**, an Infrastructure as Code (IaC) tool used to provision and manage cloud infrastructure.

The hands-on exercises use Terraform with AWS to create, configure, manage, and destroy cloud resources.

## Learning Objectives

- Understand Infrastructure as Code (IaC).
- Install and configure Terraform.
- Connect Terraform with AWS.
- Create AWS resources using Terraform.
- Work with variables and outputs.
- Understand Terraform modules.
- Manage Terraform state and detect infrastructure drift.
- Deploy a two-tier application using EC2 and RDS.
- Safely destroy infrastructure to avoid unnecessary costs.

## Environment

| Tool | Version / Configuration |
|---|---|
| Operating System | Windows 11 |
| Terraform | 1.17.2 |
| Cloud Provider | AWS |
| AWS Region | us-east-1 |
| AWS Provider | HashiCorp AWS Provider |

## Project Structure

```text
week7-terraform-practice/
│
├── day1-s3-bucket/
│   ├── main.tf
│   ├── variables.tf
│   └── outputs.tf
│
├── day3-vpc-subnets/
│   └── main.tf
│
├── day4-modules/
│   ├── main.tf
│   ├── outputs.tf
│   └── modules/
│       └── vpc/
│           ├── main.tf
│           ├── variables.tf
│           └── outputs.tf
│
├── day5-state-drift/
│   └── main.tf
│
├── day6-two-tier-app/
│   ├── main.tf
│   ├── variables.tf
│   └── outputs.tf
│
├── .gitignore
└── README.md
```

## Daily Activities

### Day 1 – Create an S3 Bucket

**Topic:** Introduction to Terraform.

**Hands-on:**
- Installed and initialized Terraform.
- Configured the AWS provider.
- Created an S3 bucket using Terraform.
- Inspected Terraform state and outputs.
- Destroyed the created infrastructure.

**Learning:** Understanding Terraform configuration files and the infrastructure provisioning workflow.

### Day 2 – Variables and Outputs

**Topic:** Terraform Variables and Outputs.

**Hands-on:**
- Used input variables to customize resource configuration.
- Used output blocks to display resource information.
- Practiced changing resource values without modifying the main configuration.

**Learning:** Variables make Terraform configurations reusable, while outputs display important resource information.

### Day 3 – VPC and Subnets

**Topic:** AWS Networking with Terraform.

**Hands-on:**
- Created a VPC.
- Configured public and private subnets.
- Used Terraform to manage networking resources.
- Verified the created infrastructure.
- Destroyed the resources after testing.

**Learning:** Understanding how Terraform can automate AWS networking infrastructure.

### Day 4 – Terraform Modules

**Topic:** Reusable Terraform Modules.

**Hands-on:**
- Created a reusable VPC module.
- Organized Terraform files into separate module directories.
- Used module inputs and outputs.
- Created AWS networking infrastructure using the module.

**Learning:** Modules help organize configurations and reuse infrastructure code.

### Day 5 – Terraform State and Drift Management

**Topic:** Terraform State Management.

**Hands-on:**
- Created a VPC using Terraform.
- Manually changed an AWS resource tag.
- Used `terraform plan` to detect infrastructure drift.
- Applied Terraform configuration to restore the expected state.
- Verified that the configuration had no further changes.
- Destroyed the test infrastructure.

**Learning:** Terraform state helps track infrastructure, and Terraform can detect differences between configuration and actual resources.

### Day 6 – Two-Tier Application Deployment

**Topic:** Deploying AWS Infrastructure using Terraform.

**Hands-on:**
- Created a VPC with public and private subnets.
- Configured an Internet Gateway and route table.
- Created security groups for web and database access.
- Deployed an EC2 instance with Amazon Linux 2023.
- Installed and configured Nginx using EC2 User Data.
- Created a private Amazon RDS PostgreSQL database.
- Configured database access only from the web server security group.
- Verified the website using an HTTP request.
- Verified the RDS database status and private accessibility.
- Destroyed all 12 Terraform-managed resources.

**Learning:** Terraform can automate the deployment and management of a complete AWS application infrastructure.

## Important Terraform Commands

| Command | Purpose |
|---|---|
| `terraform init` | Initialize the Terraform project |
| `terraform fmt` | Format Terraform files |
| `terraform validate` | Validate configuration |
| `terraform plan` | Preview infrastructure changes |
| `terraform apply` | Create or update infrastructure |
| `terraform output` | Display output values |
| `terraform state list` | List resources in Terraform state |
| `terraform destroy` | Destroy managed infrastructure |

## Key Concepts Learned

- Infrastructure as Code (IaC)
- Terraform Providers
- Terraform Resources
- Input Variables and Outputs
- Terraform State
- Infrastructure Drift
- Terraform Modules
- AWS VPC and Subnets
- EC2 and RDS Deployment
- Security Groups and Network Access
- Infrastructure Cleanup

## Security and Best Practices

- Never upload AWS credentials or passwords to GitHub.
- Do not commit Terraform state files.
- Keep `terraform.tfvars` out of version control.
- Use `.gitignore` to exclude sensitive and generated files.
- Use security groups to restrict network access.
- Keep databases private whenever possible.
- Run `terraform plan` before applying changes.
- Destroy temporary learning infrastructure after completing experiments.

## Conclusion

Week 7 provided practical experience with Terraform and AWS Infrastructure as Code. I learned how to create and manage cloud resources, use reusable modules, understand Terraform state, detect infrastructure drift, and deploy a two-tier application using EC2 and RDS.

This week improved my understanding of infrastructure automation and cloud resource management.
