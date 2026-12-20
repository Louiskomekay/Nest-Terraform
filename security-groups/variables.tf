variable "project_name" {
   description = "The name of the project"
   type        = string
 }

variable "environment" {
   description = "The environment for the project (dev, staging, prod)"
   type        = string
 }

variable "vpc_id" {
   description = "The ID of the VPC"
   type        = string
 }

variable "anywhere_cidr" {
   description = "The CIDR block for anywhere on the internet"
   type        = string
 }

variable "vpc_cidr" {
   description = "The CIDR block for the VPC"
   type        = string
 }