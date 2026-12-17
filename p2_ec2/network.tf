# Main VPC
resource "aws_vpc" "main_vpc" {
    cidr_block = var.vpc_cidr_block

    tags = {
        Name = "main vpc",
        Environment = "dev"
    }
}

# Main subnet
resource "aws_subnet" "main_subnet" {
    vpc_id = aws_vpc.main_vpc.id
    cidr_block = var.subnet_cidr_block
    availability_zone = var.availability_zone

    tags = {
        Name = "main subnet",
        Environment = "dev"
    }
}

# Main security group
resource "aws_security_group" "main_sg" {
    name = var.example_sg
    description = "Example security group"
    vpc_id = aws_vpc.main_vpc.id

    tags = {
        Name = "main security group",
        Environment = "dev"
    }
}

# Incoming rule for the security group
resource "aws_vpc_security_group_ingress_rule" "allow_ssh" {
    security_group_id = aws_security_group.main_sg.id
    description = "Allow SSH inbound traffic"
    cidr_ipv4 = "0.0.0.0/0"
    from_port = 22
    to_port = 22
    ip_protocol = "tcp" 
}