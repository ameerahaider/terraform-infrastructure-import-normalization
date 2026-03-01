# ==============================================================================
# SQS Queue Module Outputs
# ==============================================================================
# Outputs for the SQS queue resource

# ------------------------------------------------------------------------------
# Queue Identifiers
# ------------------------------------------------------------------------------
output "id" {
  value       = aws_sqs_queue.this.id
  description = "ID of the SQS queue"
}

output "arn" {
  value       = aws_sqs_queue.this.arn
  description = "ARN of the SQS queue"
}

output "url" {
  value       = aws_sqs_queue.this.url
  description = "URL of the SQS queue"
}
