
output "vpc_id" {
  description = "VPC ID returned by the module"
  value       = module.vpc.vpc_id
}

output "public_subnet_id" {
  description = "Public subnet ID returned by the module"
  value       = module.vpc.public_subnet_id
}

output "private_subnet_id" {
  description = "Private subnet ID returned by the module"
  value       = module.vpc.private_subnet_id
}
