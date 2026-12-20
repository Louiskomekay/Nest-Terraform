variable "amazon_linux_ami_id" {
  description = "The AMI ID for the Amazon Linux instance."
  type        = string
}

variable "ec2_instance_type" {
  description = "The type of EC2 instance to launch."
  type        = string
}

variable "private_app_subnet_az2_id" {
  description = "The ID of the private application subnet in availability zone 2."
  type        = string
}

variable "dms_security_group_id" {
  description = "The ID of the DMS security group."
  type        = string
}

variable "s3_full_access_instance_profile" {
  description = "The name of the IAM instance profile with S3 full access."
  type        = string
}

variable "flyway_version" {
  description = "The version of Flyway to use for database migrations."
  type        = string
}

variable "sql_script_s3_uri" {
  description = "The S3 URI of the SQL script to be executed for database migration."
  type        = string
}

variable "rds_endpoint" {
  description = "The endpoint of the RDS instance."
  type        = string
}

variable "rds_dbname" {
  description = "The name of the RDS database."
  type        = string
}

variable "rds_username" {
  description = "The username for the RDS database."
  type        = string
}

variable "rds_password" {
  description = "The password for the RDS database."
  type        = string
}

variable "project_name" {
  description = "The name of the project for which the EC2 instance is being created."
  type        = string
}

variable "environment" {
  description = "The environment for which the EC2 instance is being created."
  type        = string
}