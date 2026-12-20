#Environment variables
variable "aws_region" {
  description = "The AWS region for the project"
  type        = string
}
variable "project_name" {
  description = "The name of the project"
  type        = string
}
variable "environment" {
    description = "The environment for the project (dev, staging, prod)"
    type        = string
}
variable "project_directory" {
    description = "Project directory"
    type        = string
}

#VPC
variable "anywhere_cidr" {
  description = "CIDR block for anywhere on the internet"
  type        = string
}
variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}
variable "public_subnet_az1_cidr" {
    description = "CIDR block for the public subnet in availability zone 1"
    type        = string
}
variable "public_subnet_az2_cidr" {
    description = "CIDR block for the public subnet in availability zone 1"
    type        = string
}
variable "private_app_subnet_az1_cidr" {
    description = "CIDR block for the private application subnet in availability zone 1"
    type        = string
}
variable "private_app_subnet_az2_cidr" {
    description = "CIDR block for the private application subnet in availability zone 2"
    type        = string
}
variable "private_data_subnet_az1_cidr" {
    description = "CIDR block for the private data subnet in availability zone 1"
    type        = string
}
variable "private_data_subnet_az2_cidr" {
    description = "CIDR block for the private data subnet in availability zone 2"
    type        = string
}
