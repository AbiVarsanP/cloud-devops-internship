# 🔐 How I Secured My AWS Account

## 📌 Overview

As part of my AWS internship practice, I implemented basic security, access-control, and cost-monitoring measures to secure my AWS account.

This hands-on work helped me understand IAM, MFA, least privilege, AWS Budgets, IAM troubleshooting, and AWS CLI.

---

## 1. 🔑 Enabled MFA for the Root User

I enabled **Multi-Factor Authentication (MFA)** for the AWS root user.

MFA adds an additional authentication factor along with the account password and helps protect the root account from unauthorized access.

**Security measure:**

- Root user MFA → ✅ Enabled

---

## 2. 👤 Created an IAM Administrator User

Instead of using the root account for regular AWS tasks, I created an IAM user named:

cloud-admin

I created an IAM group:

AWS-Admins

and attached:

AdministratorAccess

to the group.

I also enabled MFA for the cloud-admin IAM user.

Configuration
Component	Configuration
IAM User	cloud-admin
IAM Group	AWS-Admins
Permission	AdministratorAccess
MFA	Enabled

This allows me to perform regular AWS administration without using the root account.

3. 🛡️ Applied the Principle of Least Privilege

I created a separate IAM user:

s3-readonly

and attached the AWS managed policy:

AmazonS3ReadOnlyAccess

The purpose was to provide the user with S3 read permissions without granting general AWS administrative permissions.

Access Testing
Action	Result
View S3 resources	✅ Allowed
Read S3 resources	✅ Allowed
Launch EC2	❌ Denied

This demonstrated the Principle of Least Privilege, where an identity should receive only the permissions required for its intended task.

4. 🚨 Troubleshot an IAM Access Denied Error

I intentionally attempted to create an S3 bucket using the s3-readonly IAM user.

The operation failed with an Access Denied error.

AWS identified the missing permission as:

s3:CreateBucket
Troubleshooting Process
Access Denied
      ↓
Read the AWS error message
      ↓
Identify the missing permission
      ↓
Add the required permission
      ↓
Retry the operation
      ↓
Bucket successfully created

I added a specific inline policy allowing:

s3:CreateBucket

After updating the policy, I successfully created a test S3 bucket.

I then deleted the test bucket after completing the exercise.

Additional IAM Error

During the bucket creation process, AWS also reported that the user did not have:

s3:PutEncryptionConfiguration

permission for applying default encryption.

This helped me understand that AWS may report additional missing permissions as the requested operation progresses.

5. 💰 Configured an AWS Budget

I created a monthly AWS budget to monitor account spending.

Budget Configuration
Setting	Value
Budget Name	Day1-Cloud-Budget
Budget Period	Monthly
Budget Amount	$5.00
Alert 1	80% Actual Cost
Alert 2	100% Actual Cost

The budget alerts help monitor AWS spending and provide an early warning when usage approaches the configured budget.

Note: An AWS Budget alert is a monitoring mechanism and does not automatically stop AWS resources.

6. 📊 Reviewed AWS Pricing and Costs

I explored the AWS Billing dashboard and Cost Explorer to understand AWS service costs.

I learned that AWS costs can be associated with services such as:

Amazon EC2
Amazon EBS
Amazon RDS
Amazon S3
Amazon VPC
AWS KMS
NAT Gateway
Public IPv4 addresses

I also reviewed AWS Credits and learned that the amount shown in Cost Explorer can differ from the final amount due because eligible AWS credits and other billing adjustments may apply.

During my September billing review, the final amount due was:

$0.00
7. 🖥️ Configured and Used AWS CLI

I verified that the AWS Command Line Interface (AWS CLI) was installed on Windows.

I configured the AWS CLI using the cloud-admin IAM user's credentials.

Verify AWS CLI Installation
aws --version
Configure AWS CLI
aws configure

I configured:

Default Region: us-east-1
Default Output Format: json
Verify AWS Identity

I used:

aws sts get-caller-identity

This confirmed that the AWS CLI was authenticated as the:

cloud-admin

IAM user.

List S3 Buckets

I used:

aws s3 ls

The command successfully displayed my S3 bucket:

day-6-demo-bucket
8. 🔒 Security Practices Learned

Through these hands-on exercises, I learned to:

Enable MFA for important AWS identities.
Avoid using the root account for regular AWS administration.
Use IAM users and groups to manage access.
Apply the Principle of Least Privilege.
Use IAM policies to control AWS permissions.
Read and troubleshoot IAM Access Denied errors.
Grant specific permissions instead of unnecessarily granting broad permissions.
Monitor AWS costs using Budgets and Cost Explorer.
Understand the role of AWS Credits in billing.
Use AWS CLI to interact with AWS services.
Remove temporary resources after completing hands-on exercises.
Never expose AWS credentials, secret keys, or MFA codes.
9. 🧩 AWS Account Security Overview

My AWS learning environment can be summarized as:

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
│
├── AWS Budget
│   └── $5 Monthly Budget
│
└── AWS CLI
    └── Configured and Verified

Note: The s3-readonly user was initially configured for S3 read-only access. During the Day 5 troubleshooting exercise, the s3:CreateBucket permission was added temporarily to demonstrate IAM troubleshooting.

🎯 Conclusion

Through this AWS internship practice, I gained hands-on experience securing and managing an AWS account using:

IAM
MFA
IAM Policies
Principle of Least Privilege
AWS Budgets
Cost Explorer
AWS Credits
IAM Troubleshooting
AWS CLI
Amazon S3

These exercises helped me understand how AWS identity, permissions, security, and cost management work together in a practical environment.

📚 Skills Practiced

AWS IAM MFA Least Privilege S3 EC2 AWS CLI AWS Budgets Cost Explorer AWS Security IAM Troubleshooting
