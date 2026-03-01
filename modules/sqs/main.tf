# ==============================================================================
# SQS Queue Resource
# ==============================================================================
# Creates an SQS queue for message queuing

resource "aws_sqs_queue" "this" {
  # Basic queue configuration
  name       = var.fifo_queue ? "${var.name}.fifo" : var.name
  fifo_queue = var.fifo_queue

  # FIFO configuration
  content_based_deduplication = var.content_based_deduplication

  # Message handling configuration
  visibility_timeout_seconds = var.visibility_timeout_seconds
  message_retention_seconds  = var.message_retention_seconds
  max_message_size           = var.max_message_size
  delay_seconds              = var.delay_seconds
  receive_wait_time_seconds  = var.receive_wait_time_seconds

  # Security configuration
  kms_master_key_id = var.kms_master_key_id

  # Dead letter queue configuration
  redrive_policy = var.redrive_policy

  # Resource tagging
  tags = var.tags
}
