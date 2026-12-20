#Environment outputs
output "aws_region" {
  description = "The AWS region for the project"
  value        = var.aws_region
}
output "project_name" {
  description = "The name of the project"
  value        = var.project_name
}
output "environment" {
    description = "The environment for the project (dev, staging, prod)"
    value        = var.environment
}

#VPC outputs
output "vpc_id" {
  description = "The ID of the VPC"
  value        = aws_vpc.dev_vpc.id
}
output "vpc_cidr" {
    description = "The CIDR block for the VPC"
    value        = var.vpc_cidr
}
output "anywhere_cidr" {
    description = "The CIDR block for anywhere on the internet"
    value        = var.anywhere_cidr
}
output "internet_gateway" {
    description = "The internet gateway"
    value        = aws_internet_gateway.dev_igw
}

output "public_subnet_az1_id" {
    description = "The ID of the public subnet in availability zone 1"
    value        = aws_subnet.public_subnet_az1.id
}
output "public_subnet_az2_id" {
    description = "The ID of the public subnet in availability zone 2"
    value        = aws_subnet.public_subnet_az2.id
}

output "private_app_subnet_az1_id" {
    description = "The ID of the private application subnet in availability zone 1"
    value        = aws_subnet.private_app_subnet_az1.id
}
output "private_app_subnet_az2_id" {
    description = "The ID of the private application subnet in availability zone 2"
    value        = aws_subnet.private_app_subnet_az2.id
}

output "private_data_subnet_az1_id" {
    description = "The ID of the private data subnet in availability zone 1"
    value        = aws_subnet.private_data_subnet_az1.id
}
output "private_data_subnet_az2_id" {
    description = "The ID of the private data subnet in availability zone 2"
    value        = aws_subnet.private_data_subnet_az2.id
}

output "availability_zones_1" {
    description = "Availability zone 1"
    value        = data.aws_availability_zones.available.names[0]
}
output "availability_zones_2" {
    description = "Availability zone 2"
    value        = data.aws_availability_zones.available.names[1]
}
