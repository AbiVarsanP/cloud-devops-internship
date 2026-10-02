# How I Secured My AWS Account

## Overview

As part of my AWS learning and internship practice, I implemented several basic security and cost-control measures to secure my AWS account and follow the principle of least privilege.

## 1. Enabled MFA for the Root User

I enabled Multi-Factor Authentication (MFA) for the AWS root user.

MFA provides an additional authentication factor along with the account password.

This helps protect the root account from unauthorized access.

## 2. Created an IAM Admin User

Instead of using the root account for regular AWS tasks, I created an IAM user named:

`cloud-admin`

The user was added to the:

`AWS-Admins`

group.

The group has the `AdministratorAccess` policy attached.

I also enabled MFA for the `cloud-admin` user.

## 3. Applied the Principle of Least Privilege

I created a separate IAM user:

`s3-readonly`

and attached:

`AmazonS3ReadOnlyAccess`

This user was able to view S3 resources but could not launch EC2 instances.

This demonstrated the principle of least privilege, where users receive only the permissions required for their tasks.

## 4. Troubleshot an IAM Access Denied Error

I intentionally attempted to create an S3 bucket using the `s3-readonly` user.

The operation failed because the user did not have:

`s3:CreateBucket`

permission.

I identified the missing permission from the AWS error message and added a specific inline policy allowing:

`s3:CreateBucket`

After updating the policy, I successfully created a test S3 bucket.

I then deleted the test bucket after completing the exercise.

## 5. Configured an AWS Budget

I created a monthly AWS budget of:

`$5`

with alerts at:

- 80% of the budget
- 100% of the budget

This helps monitor AWS spending and provides an early warning when costs increase.

## 6. Reviewed AWS Costs

I explored AWS Cost Explorer and the Billing dashboard to understand AWS service costs.

I also reviewed AWS Credits and learned that Cost Explorer usage/cost information can differ from the final amount due because credits and other billing adjustments can apply.

## 7. Configured AWS CLI

I installed and configured the AWS CLI on Windows.

I authenticated the CLI using the `cloud-admin` IAM user's credentials.

I verified the identity using:

```bash
aws sts get-caller-identity
