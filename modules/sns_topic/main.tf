# ==============================================================================
# SNS Topic Resource
# ==============================================================================
# Creates an SNS topic for message publishing and subscriptions

# Local values for topic name formatting
locals {
  topic_name = var.fifo && !endswith(var.name, ".fifo") ? "${var.name}.fifo" : var.name
}

resource "aws_sns_topic" "this" {
  # Basic topic configuration
  name         = local.topic_name
  display_name = var.display_name

  # FIFO configuration
  fifo_topic                  = var.fifo
  content_based_deduplication = var.content_based_deduplication

  # Security configuration
  kms_master_key_id = var.kms_master_key_id

  # Policy configuration
  policy          = var.policy
  delivery_policy = var.delivery_policy

  # Resource tagging
  tags = var.tags
}
