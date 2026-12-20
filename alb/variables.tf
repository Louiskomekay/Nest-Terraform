variable "project_name" {
  description = "The name of the project."
  type        = string
}

variable "environment" {
  description = "The environment (e.g., dev, staging, prod)."
  type        = string
}

variable "alb_security_group_id" {
  description = "The ID of the security group for the ALB."
  type        = string
}

variable "public_subnet_az1_id" {
  description = "The ID of the first public subnet."
  type        = string
}

variable "public_subnet_az2_id" {
  description = "The ID of the second public subnet."
  type        = string
}

variable "target_type" {
  description = "The type of target for the target group (e.g., instance, ip, lambda)."
  type        = string
}

variable "vpc_id" {
  description = "The ID of the VPC."
  type        = string
}

variable "health_check_path" {
  description = "The path for the health check."
  type        = string
}

variable "certificate_arn" {
  description = "The ARN of the ACM certificate."
  type        = string
}