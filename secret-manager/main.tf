data "aws_secretsmanager_secret_version" "secrets" {
  secret_id = var.secret_name
}

# Parse the secret's plain-text JSON so that we can easily reference it's data like you would JS object or Python dictionary
locals {
  secrets = jsondecode(data.aws_secretsmanager_secret_version.secrets.secret_string)
}