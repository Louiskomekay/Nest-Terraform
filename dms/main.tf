# EC2 instance for database migration
resource "aws_instance" "db_migrate_server" {
  ami                    = var.amazon_linux_ami_id
  instance_type          = var.ec2_instance_type
  subnet_id              = var.private_app_subnet_az2_id
  vpc_security_group_ids = [var.dms_security_group_id]
  iam_instance_profile   = var.s3_full_access_instance_profile

  user_data_base64 = base64encode(templatefile("${path.module}/db-migrate-script.sh.tpl", {
    FLYWAY_VERSION    = var.flyway_version
    SQL_SCRIPT_S3_URI = var.sql_script_s3_uri
    RDS_ENDPOINT      = var.rds_endpoint
    RDS_DB_NAME       = var.rds_dbname
    RDS_DB_USERNAME   = var.rds_username
    RDS_DB_PASSWORD   = var.rds_password
  }))

  depends_on = [
    var.rds_dbname,
    var.s3_full_access_instance_profile
  ]

  tags = {
    Name        = "${var.project_name}-db-migrate-server"
    Environment = var.environment
  }

}