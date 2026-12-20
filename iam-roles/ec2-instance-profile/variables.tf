variable "project_name" {
  description = "The name of the project for which the IAM role is being created."
  type        = string
}

variable "environment" {
  description = "The environment for which the IAM role is being created."
  type        = string
}