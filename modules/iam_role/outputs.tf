# ==============================================================================
# IAM Role Module Outputs
# ==============================================================================
# Outputs for the IAM role resource

# ------------------------------------------------------------------------------
# Role Identifiers
# ------------------------------------------------------------------------------
output "role_arn" {
  value       = aws_iam_role.role.arn
  description = "ARN of the IAM role"
}

output "role_id" {
  value       = aws_iam_role.role.id
  description = "ID of the IAM role"
}

output "role_name" {
  value       = aws_iam_role.role.name
  description = "Name of the IAM role"
}
