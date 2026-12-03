output "s3_bucket_name" {
  description = "Name of the created S3 bucket"
  value       = aws_s3_bucket.learning_bucket.bucket
}

output "s3_bucket_arn" {
  description = "ARN of the created S3 bucket"
  value       = aws_s3_bucket.learning_bucket.arn
}

output "aws_region" {
  description = "AWS region where the bucket is created"
  value       = var.aws_region
}