# 🔐 AWS Account Security & Cost Monitoring

## 📌 Overview

As part of my AWS internship practice, I implemented essential security, identity and access management, cost-monitoring, and command-line operations in AWS.

This hands-on project helped me understand how to secure an AWS account, manage IAM permissions, troubleshoot access-denied errors, monitor cloud spending, and interact with AWS services using the AWS CLI.

### 🎯 Objectives

* Secure the AWS root user using Multi-Factor Authentication (MFA).
* Create and manage IAM users and groups.
* Apply the Principle of Least Privilege.
* Troubleshoot IAM permission errors.
* Configure AWS Budgets for cost monitoring.
* Explore AWS Billing, Cost Explorer, and AWS Credits.
* Configure and verify AWS CLI authentication.
* Practice safe resource management.

---

## 🛠️ AWS Services & Tools Used

| Service / Tool    | Purpose                                 |
| ----------------- | --------------------------------------- |
| AWS IAM           | Identity and access management          |
| MFA               | Additional authentication security      |
| Amazon S3         | Storage and permission testing          |
| Amazon EC2        | Testing access restrictions             |
| AWS Budgets       | Monthly spending monitoring             |
| AWS Cost Explorer | Reviewing AWS service costs             |
| AWS Billing       | Reviewing charges and credits           |
| AWS CLI           | Managing AWS resources through commands |
| AWS STS           | Verifying the authenticated identity    |

---

## 1. 🔑 Enabled MFA for the Root User

I enabled **Multi-Factor Authentication (MFA)** for the AWS root user.

MFA adds an additional authentication factor beyond the account password, helping protect the root account against unauthorized access.

**Configuration:**

* Root user MFA: Enabled
* Purpose: Strengthen account security
* Best practice: Avoid using the root user for routine AWS operations.

---

## 2. 👤 Created an IAM Administrator User

I created a dedicated IAM user for regular AWS administration instead of using the root account.

### Configuration

| Component         | Configuration         |
| ----------------- | --------------------- |
| IAM User          | `cloud-admin`         |
| IAM Group         | `AWS-Admins`          |
| Permission Policy | `AdministratorAccess` |
| MFA               | Enabled               |

### Implementation

1. Created the IAM user `cloud-admin`.
2. Created the IAM group `AWS-Admins`.
3. Attached the AWS managed policy `AdministratorAccess` to the group.
4. Added `cloud-admin` to the group.
5. Enabled MFA for the IAM user.

This exercise helped me understand how IAM groups simplify permission management for users with similar responsibilities.

**Security note:** `AdministratorAccess` provides broad permissions. For production environments, permissions should be restricted according to the user's actual responsibilities.

---

## 3. 🛡️ Applied the Principle of Least Privilege

I created a separate IAM user named `s3-readonly` to test restricted access to Amazon S3.

### Initial Configuration

| Component             | Configuration            |
| --------------------- | ------------------------ |
| IAM User              | `s3-readonly`            |
| Policy                | `AmazonS3ReadOnlyAccess` |
| Intended Access       | Read-only access to S3   |
| Administrative Access | Not granted              |

### Access Testing

| Action                        | Result    |
| ----------------------------- | --------- |
| View S3 resources             | ✅ Allowed |
| Read accessible S3 resources  | ✅ Allowed |
| Launch EC2 instances          | ❌ Denied  |
| Create an S3 bucket initially | ❌ Denied  |

This demonstrated the **Principle of Least Privilege**, which means providing an identity with only the permissions needed to perform its intended tasks.

---

## 4. 🚨 IAM Access Denied Troubleshooting

During my IAM practice, I intentionally attempted to create an S3 bucket using the `s3-readonly` IAM user.

The operation failed because the user did not initially have the required permissions.

### Troubleshooting Workflow

```text
Attempt S3 Bucket Creation
          |
          v
    Access Denied
          |
          v
  Review AWS Error Message
          |
          v
 Identify Missing Permission
          |
          v
  Update IAM Policy
          |
          v
     Retry Operation
          |
          v
  Bucket Created Successfully
          |
          v
  Delete Test Resources
```

### Permissions Identified

The initial operation reported the missing permission:

```text
s3:CreateBucket
```

I added a specific inline policy named `Day5-AllowCreateBucket` to allow the bucket creation operation.

During the process, AWS also reported a missing permission related to:

```text
s3:PutEncryptionConfiguration
```

This helped me understand that an AWS operation may require multiple permissions depending on the requested actions and configuration.

After updating the required permissions, I successfully created a test S3 bucket and deleted it after completing the exercise.

### Key Learning

* Read the complete AWS error message.
* Identify the specific denied action.
* Review the applicable IAM policies.
* Grant only the permissions necessary for the exercise.
* Retry the operation and verify the result.
* Remove temporary resources after testing.

**Important:** The `s3-readonly` user was no longer strictly read-only after adding the bucket creation permission. A separate test user or temporary policy would be preferable for production-style least-privilege demonstrations.

---

## 5. 💰 Configured an AWS Budget

I created a monthly AWS budget to monitor account spending and receive alerts when costs approach the configured threshold.

### Budget Configuration

| Setting       | Value               |
| ------------- | ------------------- |
| Budget Name   | `Day1-Cloud-Budget` |
| Budget Period | Monthly             |
| Budget Amount | `$5.00`             |
| Alert 1       | 80% of actual cost  |
| Alert 2       | 100% of actual cost |

### Purpose

The budget helps me monitor AWS usage and identify unexpected increases in spending.

At the configured budget amount:

* 80% threshold = `$4.00`
* 100% threshold = `$5.00`

**Important:** AWS Budget alerts notify you about spending thresholds. They do not automatically stop running resources or prevent additional charges.

---

## 6. 📊 Reviewed AWS Billing and Cost Explorer

I explored the AWS Billing dashboard and Cost Explorer to understand how AWS usage can generate charges.

### Services Reviewed

* Amazon EC2
* Amazon EBS
* Amazon RDS
* Amazon S3
* Amazon VPC
* AWS KMS
* NAT Gateway
* Public IPv4 addresses

### AWS Credits and Billing

I reviewed AWS Credits and learned that the amount shown in Cost Explorer may differ from the final amount due because of eligible credits, billing adjustments, and other factors.

During my September billing review, the final amount due was:

**Final amount due: `$0.00`**

This exercise helped me understand the importance of monitoring both resource usage and the billing dashboard rather than relying only on the presence of AWS credits.

---

## 7. 🖥️ Configured and Verified AWS CLI

I verified the AWS Command Line Interface installation on Windows and configured it to interact with AWS services.

### Step 1: Verify Installation

```bash
aws --version
```

### Step 2: Configure AWS CLI

```bash
aws configure
```

Configuration used:

| Setting               | Value         |
| --------------------- | ------------- |
| IAM Identity          | `cloud-admin` |
| Default Region        | `us-east-1`   |
| Default Output Format | `json`        |

The AWS CLI configuration requires an access key ID and secret access key when using the standard `aws configure` credential setup.

### Step 3: Verify Authenticated Identity

```bash
aws sts get-caller-identity
```

This command successfully confirmed that the CLI was authenticated as the `cloud-admin` IAM user.

### Step 4: List S3 Buckets

```bash
aws s3 ls
```

The command successfully displayed my S3 bucket:

```text
day-6-demo-bucket
```

This exercise helped me understand how AWS CLI commands can be used to inspect identities and interact with AWS resources without relying entirely on the AWS Management Console.

**Security note:** Never commit AWS access keys, secret keys, session tokens, or MFA codes to a public GitHub repository. For production workloads, prefer IAM roles or temporary credentials where appropriate.

---

## 8. 🔒 AWS Account Security Architecture

The following diagram summarizes the configuration practiced during these exercises.

```text
AWS Account
│
├── Root User
│   └── MFA Enabled
│
├── IAM User: cloud-admin
│   ├── MFA Enabled
│   └── Group: AWS-Admins
│       └── AdministratorAccess
│
├── IAM User: s3-readonly
│   ├── AmazonS3ReadOnlyAccess
│   └── Day5-AllowCreateBucket
│       └── Additional Bucket Creation Permission
│
├── AWS Cost Management
│   ├── Monthly Budget: $5.00
│   ├── Alert: 80% Actual Cost
│   └── Alert: 100% Actual Cost
│
└── AWS CLI
    ├── Region: us-east-1
    ├── Output: JSON
    └── Identity Verification: AWS STS
```

**Note:** The `s3-readonly` user initially had read-only S3 permissions. The additional inline policy was introduced temporarily during the IAM troubleshooting exercise. As a result, the user's effective permissions were broader than read-only access.

---

## 9. 📚 Key Skills Practiced

Through this hands-on project, I gained practical exposure to:

* **AWS Identity and Access Management:** Creating users, groups, and policies.
* **Multi-Factor Authentication:** Strengthening authentication security.
* **Least Privilege:** Restricting access according to task requirements.
* **IAM Troubleshooting:** Understanding and resolving access-denied errors.
* **Amazon S3:** Testing bucket permissions and managing test resources.
* **AWS Budgets:** Configuring cost thresholds and alerts.
* **Cost Explorer:** Reviewing AWS service usage and charges.
* **AWS Credits:** Understanding the relationship between credits and billing.
* **AWS CLI:** Executing commands to interact with AWS.
* **AWS STS:** Verifying the active AWS identity.
* **Cloud Security:** Understanding credential protection and access management.

---

## 🎯 Conclusion

This project gave me hands-on experience with essential AWS account security and cost-management practices.

By configuring MFA, managing IAM users and groups, testing permission boundaries, troubleshooting access-denied errors, configuring a monthly budget, and using AWS CLI, I developed a practical understanding of how AWS identity, access control, security, and billing work together.

These exercises also reinforced the importance of granting minimal permissions, monitoring cloud costs, protecting credentials, and cleaning up temporary resources after experimentation.

This project forms part of my ongoing AWS cloud learning and internship preparation.

---

## 🏷️ Technologies & Skills

`AWS IAM` · `MFA` · `Least Privilege` · `Amazon S3` · `Amazon EC2` · `AWS CLI` · `AWS STS` · `AWS Budgets` · `Cost Explorer` · `AWS Billing` · `IAM Policies` · `Cloud Security` · `Cost Monitoring` · `IAM Troubleshooting`

---

## ⚠️ Security Disclaimer

This repository documents hands-on learning exercises conducted in my own AWS environment.

* Do not upload AWS credentials or sensitive account information.
* Avoid exposing account IDs, secret keys, access tokens, or MFA codes.
* Review IAM policies before granting permissions.
* Remove temporary permissions and resources after testing.
* Monitor AWS usage and billing regularly.
* Use IAM roles and temporary credentials where possible.
