# Variables that can be changed to customize this project
variable "aws_region" {
  type        = string
  description = "AWS region for the project"
  default     = "us-east-1"
}

variable "availability_zone" {
  type        = string
  description = "Availability zone for the project"
  default     = "us-east-1a"
}

variable "vpc_cidr_block" {
  type        = string
  description = "CIRD block for the main VPC"
  default     = "172.0.0.0/16"
}

variable "subnet_cidr_block" {
  type        = string
  description = "CIRD block for the main subnet"
  default     = "172.0.0.0/24"
}

variable "example_sg" {
  type        = string
  description = "Example security group name"
  default     = "example-sg"
}