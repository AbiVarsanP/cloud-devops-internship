# Week 4 – EC2, S3, RDS & AWS CLI

## Overview
This week focused on deploying a two-tier application using AWS services. Practiced EC2 instance management, S3 storage, PostgreSQL RDS, secure database connectivity, troubleshooting, and AWS CLI operations.

## Learning Objectives
- Understand EC2 instance types, AMIs, and key pairs.
- Configure S3 buckets, versioning, and static website hosting.
- Deploy PostgreSQL RDS in a private subnet.
- Establish secure connectivity between EC2 and RDS.
- Troubleshoot application-to-database connectivity.
- Practice AWS resource management using AWS CLI.

## Daily Progress

### Day 1 – Amazon EC2
- Learned EC2 instance types, AMIs, and key pairs.
- Launched an EC2 instance in a public subnet.
- Installed and configured Nginx.
- Verified web server accessibility.

### Day 2 – Amazon S3
- Learned S3 buckets, versioning, and lifecycle rules.
- Hands-on: S3 static website hosting.

### Day 3 – Amazon RDS
- Explored RDS database engines and Multi-AZ concepts.
- Created a PostgreSQL RDS instance in a private subnet.
- Configured database security.

### Day 4 – EC2 to RDS Connectivity
- Connected to PostgreSQL RDS from EC2.
- Configured security group access using the EC2 security group as the source.
- Tested database connectivity using PostgreSQL client tools.

### Day 5 – Troubleshooting
- Practiced diagnosing database connectivity issues.
- Reviewed security group and subnet configurations.
- Verified that RDS was not publicly accessible.
- Confirmed secure EC2-to-RDS connectivity.

### Day 6 – AWS CLI
- Learning objective: Repeat the infrastructure setup using AWS CLI commands.
- Hands-on: Script the two-tier infrastructure setup.

### Day 7 – Review and Cleanup
- Reviewed the two-tier application architecture.
- Documented the infrastructure and learning outcomes.
- Cleaned up practice resources to avoid unnecessary AWS charges.

## Architecture

```text
             Internet
                 |
                 |
          Internet Gateway
                 |
          Public Subnet
                 |
             EC2 Instance
               Nginx
                 |
          Private Subnet
                 |
             RDS PostgreSQL
                 |
             Database
```

## AWS Services & Tools
- Amazon EC2
- Amazon S3
- Amazon RDS (PostgreSQL)
- Amazon VPC
- Security Groups
- AWS CLI
- Linux
- Nginx
- PostgreSQL / psql

## Key Learnings
- Deploying and managing EC2 instances.
- Hosting static websites using S3.
- Configuring private RDS databases.
- Securing communication between application and database tiers.
- Troubleshooting network and database connectivity.
- Managing AWS infrastructure through the CLI.

## Cleanup
Practice resources were cleaned up after the exercises to avoid unnecessary AWS costs.
