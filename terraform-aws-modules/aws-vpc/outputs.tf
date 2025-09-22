# modules/vpc/outputs.tf

output "vpc_id" {
  description = "ID of the VPC"
  value       = aws_vpc.main.id
}

output "vpc_arn" {
  description = "ARN of the VPC"
  value       = aws_vpc.main.arn
}

output "vpc_cidr_block" {
  description = "CIDR block of the VPC"
  value       = aws_vpc.main.cidr_block
}

output "default_security_group_id" {
  description = "Default security group ID of the VPC"
  value       = aws_vpc.main.default_security_group_id
}

output "default_route_table_id" {
  description = "Default route table ID of the VPC"
  value       = aws_vpc.main.default_route_table_id
}