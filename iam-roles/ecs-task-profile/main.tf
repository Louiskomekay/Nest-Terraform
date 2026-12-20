# ECS Task Execution Role
# This role is used by ECS to access your image on ECR

# Define the service that'll assume the role.
data "aws_iam_policy_document" "ecs_task_execution_assume_role_policy" {
  statement {
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["ecs-tasks.amazonaws.com"]
    }
  }
}

# Then we create the role and attach the assume rolepolicy to it.
resource "aws_iam_role" "ecs_task_execution_role" {
  name               = "${var.environment}-${var.project_name}-role-ecs-task-execution"
  assume_role_policy = data.aws_iam_policy_document.ecs_task_execution_assume_role_policy.json

  tags = {
    Name = "${var.environment}-${var.project_name}-role-ecs-task-execution"
  }
}

# Then we attach the AmazonECSTaskExecutionRolePolicy to the role.
resource "aws_iam_role_policy_attachment" "ecs_task_execution_role_policy" {
  role       = aws_iam_role.ecs_task_execution_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
}




# ECS Task Role
# This role is used by your ECS tasks to access AWS services like S3, CloudWatch 

# Define the service that'll assume the role.
data "aws_iam_policy_document" "ecs_task_role_policy" {
  statement {
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["ecs-tasks.amazonaws.com"]
    }
  }
}

# Then we create the role and attach the assume role policy to it.
resource "aws_iam_role" "ecs_task_role" {
  name               = "${var.environment}-${var.project_name}-role-ecs-task"
  assume_role_policy = data.aws_iam_policy_document.ecs_task_role_policy.json

  tags = {
    Name = "${var.environment}-${var.project_name}-role-ecs-task"
  }
}

# Then we attach the AmazonS3ReadOnlyAccess policy to the role.
# This allows the ECS task to read from S3 buckets.
resource "aws_iam_role_policy_attachment" "ecs_task_s3_read_only" {
  role       = aws_iam_role.ecs_task_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonS3ReadOnlyAccess"
}

# Then we attach the CloudWatchLogsFullAccess policy to the role.
# This allows the ECS task to write logs to CloudWatch.
resource "aws_iam_role_policy_attachment" "ecs_task_cloudwatch_logs" {
  role       = aws_iam_role.ecs_task_role.name
  policy_arn = "arn:aws:iam::aws:policy/CloudWatchLogsFullAccess"
}

# Then we attach the SecretsManagerReadWrite policy to the role.
# This allows the ECS task to read and write secrets from AWS Secrets Manager.
resource "aws_iam_role_policy_attachment" "ecs_task_secrets_manager" {
  role       = aws_iam_role.ecs_task_role.name
  policy_arn = "arn:aws:iam::aws:policy/SecretsManagerReadWrite"
}

# Then we attach the AmazonSSMFullAccess policy to the role.
# This allows the ECS task to manage Systems Manager parameters.
resource "aws_iam_role_policy_attachment" "ecs_task_ssm" {
  role       = aws_iam_role.ecs_task_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMFullAccess"
}
