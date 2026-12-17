output "vpc_created" {
  description = "VPC created"
  value       = aws_vpc.main_vpc.id
}

output "subnet_created" {
  description = "Subnet created"
  value       = aws_subnet.main_subnet.id
}