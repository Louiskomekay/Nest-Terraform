output "s3_full_access_instance_profile" {
  description = "The IAM instance profile with S3 full access."
  value       = aws_iam_instance_profile.s3_full_access_instance_profile.name
}