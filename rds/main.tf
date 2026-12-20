# Database subnet group for RDS
resource "aws_db_subnet_group" "database_subnet_group" {
  name        = "${var.project_name}-subnet-group"
  subnet_ids  = [var.private_data_subnet_az1_id, var.private_data_subnet_az2_id]
  description = "Private data subnets for RDS"

  tags = {
    Name = "${var.project_name}-subnet-group"
  }
}

# RDS instance
resource "aws_db_instance" "database_instance" {
  engine                 = var.database_engine
  engine_version         = var.database_engine_version
  multi_az               = var.multi_az_deployment
  identifier             = "${var.project_name}-${var.environment}-rds-instance"
  username               = var.rds_username
  password               = var.rds_password
  db_name                = var.rds_dbname
  instance_class         = var.database_instance_class
  allocated_storage      = 200
  db_subnet_group_name   = aws_db_subnet_group.database_subnet_group.name
  vpc_security_group_ids = [var.database_security_group_id]
  availability_zone      = var.availability_zones_1
  skip_final_snapshot    = true
  publicly_accessible    = var.publicly_accessible
}