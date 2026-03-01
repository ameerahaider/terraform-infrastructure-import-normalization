# ==============================================================================
# Auto Scaling Group Module Outputs
# ==============================================================================
# Outputs for the Auto Scaling Group resource

# ------------------------------------------------------------------------------
# ASG Identifiers
# ------------------------------------------------------------------------------
output "asg_id" {
  description = "Auto Scaling Group ID"
  value       = aws_autoscaling_group.this.id
}

output "asg_arn" {
  description = "Auto Scaling Group ARN"
  value       = aws_autoscaling_group.this.arn
}

output "asg_name" {
  description = "Auto Scaling Group Name"
  value       = aws_autoscaling_group.this.name
}
