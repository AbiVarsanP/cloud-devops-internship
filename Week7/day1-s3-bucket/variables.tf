variable "aws_region" {
  description = "AWS region for the S3 bucket"
  type        = string
  default     = "us-east-1"
}

variable "bucket_name" {
  description = "Globally unique S3 bucket name"
  type        = string
  default     = "cloud-learning-terraform-s3-abi20261117x7-day2"
}

variable "environment" {
  description = "Environment tag for the bucket"
  type        = string
  default     = "Learning"
}