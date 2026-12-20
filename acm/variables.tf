variable "domain_name" {
    description = "The domain name for the ACM certificate"
    type        = string
}

variable "alternative_names" {
    description = "The alternative names for the ACM certificate"
    type        = string
}