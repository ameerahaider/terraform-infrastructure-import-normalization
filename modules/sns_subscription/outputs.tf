output "arn" {
  description = "ARN of the SNS subscription"
  value       = aws_sns_topic_subscription.this.arn
}

output "id" {
  description = "ID of the SNS subscription"
  value       = aws_sns_topic_subscription.this.id
}
