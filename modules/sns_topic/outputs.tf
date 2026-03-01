# ==============================================================================
# SNS Topic Module Outputs
# ==============================================================================
# Outputs for the SNS topic resource

# ------------------------------------------------------------------------------
# Topic Identifiers
# ------------------------------------------------------------------------------
output "arn" {
  description = "ARN of the SNS topic"
  value       = aws_sns_topic.this.arn
}

output "name" {
  description = "Name of the SNS topic"
  value       = aws_sns_topic.this.name
}

output "id" {
  description = "ID of the SNS topic"
  value       = aws_sns_topic.this.id
}
