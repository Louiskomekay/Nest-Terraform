variable "private_app_subnet_az2_id" {
  description = "The ID of the private application subnet in availability zone 2"
  type        = string
}

variable "eice_security_group_id" {
  description = "The ID of the EICE security group"
  type        = string
}

variable "project_name" {
  description = "The name of the project"
  type        = string
}

variable "environment" {
  description = "The environment name"
  type        = string
}