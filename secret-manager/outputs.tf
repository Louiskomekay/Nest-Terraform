output "rds_username" {
    description = "The username from the secret"
    value       = local.secrets.username
}
output "rds_password" {
    description = "The password from the secret"
    value       = local.secrets.password
}
output "rds_dbname" {
    description = "The database name from the secret"
    value       = local.secrets.dbname
}