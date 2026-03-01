# ==============================================================================
# IAM Instance Profile Module Outputs
# ==============================================================================
# Outputs for the IAM instance profile resource

# ------------------------------------------------------------------------------
# Instance Profile Identifiers
# ------------------------------------------------------------------------------
output "profile_id" {
  value       = aws_iam_instance_profile.this.id
  description = "ID of the IAM instance profile"
}

output "profile_name" {
  value       = aws_iam_instance_profile.this.name
  description = "Name of the IAM instance profile"
}

output "profile_arn" {
  value       = aws_iam_instance_profile.this.arn
  description = "ARN of the IAM instance profile"
}
