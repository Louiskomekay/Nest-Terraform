#NAT gateway module variables
variable "project_name" {
  description = "The name of the project"
  type        = string
}

variable "environment" {
  description = "The environment name"
  type        = string
}

variable "anywhere_cidr" {
  description = "The CIDR block for anywhere on the internet"
  type        = string
}

variable "public_subnet_az1_id" {
  description = "The ID of the public subnet in availability zone 1"
  type        = string
}

variable "internet_gateway" {
  description = "The internet gateway"
  type        = any
}

variable "vpc_id" {
  description = "The ID of the VPC"
  type        = string
}

variable "private_app_subnet_az1_id" {
    description = "The ID of the private application subnet in availability zone 1"
    type        = string
}

variable "private_app_subnet_az2_id" {
    description = "The ID of the private application subnet in availability zone 1"
    type        = string
}

variable "private_data_subnet_az1_id" {
    description = "The ID of the private data subnet in availability zone 1"
    type        = string
}

variable "private_data_subnet_az2_id" {
    description = "The ID of the private data subnet in availability zone 2"
    type        = string
}