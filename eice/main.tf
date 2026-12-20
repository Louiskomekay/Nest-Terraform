# EC2 Instance connect endpoint (EICE) for private SSH access to EC2 instances
resource "aws_ec2_instance_connect_endpoint" "instance_connect_endpoint" {
  subnet_id          = var.private_app_subnet_az2_id
  security_group_ids = [var.eice_security_group_id]

  tags = {
    Name = "${var.project_name}-${var.environment}-eice"
  }
}