# ==============================================================================
# Launch Template Module Outputs
# ==============================================================================
# Outputs for the launch template resource

# ------------------------------------------------------------------------------
# Template Identifiers
# ------------------------------------------------------------------------------
output "id" {
  description = "Launch Template ID"
  value       = aws_launch_template.this.id
}

output "arn" {
  description = "Launch Template ARN"
  value       = aws_launch_template.this.arn
}

output "latest_version" {
  description = "Latest version of the launch template"
  value       = aws_launch_template.this.latest_version
}
