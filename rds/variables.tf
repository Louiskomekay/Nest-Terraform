variable "project_name" {
  description = "The name of the project"
  type        = string
}

variable "environment" {
  description = "The environment (e.g., dev, prod)"
  type        = string
}

variable "private_data_subnet_az1_id" {
  description = "The ID of the private data subnet in Availability Zone 1"
  type        = string
}

variable "private_data_subnet_az2_id" {
  description = "The ID of the private data subnet in Availability Zone 2"
  type        = string
}

variable "database_engine" {
  description = "The database engine to use for the RDS instance"
  type        = string
}

variable "database_engine_version" {
  description = "The version of the database engine to use for the RDS instance"
  type        = string
}

variable "multi_az_deployment" {
  description = "Whether to deploy the RDS instance in a Multi-AZ configuration"
  type        = bool
}

variable "rds_username" {
  description = "The username for the RDS instance"
  type        = string
}

variable "rds_password" {
  description = "The password for the RDS instance"
  type        = string
}

variable "rds_dbname" {
  description = "The database name for the RDS instance"
  type        = string
}

variable "database_instance_class" {
  description = "The instance class for the RDS instance"
  type        = string
}

variable "database_security_group_id" {
  description = "The ID of the security group to associate with the RDS instance"
  type        = string
}

variable "availability_zones_1" {
  description = "The availability zone for the RDS instance"
  type        = string
}

variable "publicly_accessible" {
  description = "Whether the RDS instance should be publicly accessible"
  type        = bool
}