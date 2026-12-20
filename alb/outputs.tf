output "application_load_balancer_arn" {
  description = "ARN of the Application Load Balancer"
  value       = aws_lb.application_load_balancer.arn
}

output "alb_target_group_arn" {
  description = "ARN of the ALB Target Group"
  value       = aws_lb_target_group.alb_target_group.arn
}

output "alb_dns_name" {
  description = "DNS name of the Application Load Balancer"
  value       = aws_lb.application_load_balancer.dns_name
}

output "alb_zone_id" {
  description = "The ID of the Availability Zone for the ALB"
  value       = aws_lb.application_load_balancer.zone_id
}
