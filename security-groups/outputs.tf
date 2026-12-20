output "eice_security_group_id" {
  description = "The ID of the EICE security group"
  value       = aws_security_group.eice_security_group.id
}

output "alb_security_group_id" {
  description = "The ID of the ALB security group"
  value       = aws_security_group.alb_security_group.id
}

output "webapp_security_group_id" {
  description = "The ID of the Web Application security group"
  value       = aws_security_group.webapp_security_group.id
}

output "dms_security_group_id" {
  description = "The ID of the DMS security group"
  value       = aws_security_group.dms_security_group.id
}

output "database_security_group_id" {
  description = "The ID of the Database security group"
  value       = aws_security_group.database_security_group.id
}