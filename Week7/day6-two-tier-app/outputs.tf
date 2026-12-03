output "vpc_id" {
  description = "ID of the application VPC"
  value       = aws_vpc.main.id
}

output "ec2_public_ip" {
  description = "Public IP address of the web server"
  value       = aws_instance.web.public_ip
}

output "ec2_public_dns" {
  description = "Public DNS name of the web server"
  value       = aws_instance.web.public_dns
}

output "rds_endpoint" {
  description = "Private endpoint of the PostgreSQL database"
  value       = aws_db_instance.main.endpoint
}

output "rds_address" {
  description = "Private hostname of the PostgreSQL database"
  value       = aws_db_instance.main.address
}