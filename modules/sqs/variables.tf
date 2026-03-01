# ==============================================================================
# SQS Queue Module Variables
# ==============================================================================
# This module creates an SQS queue for message queuing

# ------------------------------------------------------------------------------
# Basic Queue Configuration
# ------------------------------------------------------------------------------
variable "name" {
  description = "Name of the SQS queue"
  type        = string
}

variable "fifo_queue" {
  description = "Whether to create a FIFO queue"
  type        = bool
  default     = false
}

variable "content_based_deduplication" {
  description = "Enables content-based deduplication for FIFO queues"
  type        = bool
  default     = false
}

# ------------------------------------------------------------------------------
# Message Configuration
# ------------------------------------------------------------------------------
variable "visibility_timeout_seconds" {
  description = "Time in seconds that a received message is hidden from other consumers"
  type        = number
  default     = 30
}

variable "message_retention_seconds" {
  description = "How long (in seconds) the queue retains a message"
  type        = number
  default     = 345600 # 4 days
}

variable "max_message_size" {
  description = "Maximum message size in bytes"
  type        = number
  default     = 262144 # 256 KB
}

variable "delay_seconds" {
  description = "Default delay for messages"
  type        = number
  default     = 0
}

variable "receive_wait_time_seconds" {
  description = "Wait time for long polling"
  type        = number
  default     = 0
}

# ------------------------------------------------------------------------------
# Security and Dead Letter Configuration
# ------------------------------------------------------------------------------
variable "kms_master_key_id" {
  description = "KMS key ARN for server-side encryption (null for AWS-managed key)"
  type        = string
  default     = null
}

variable "redrive_policy" {
  description = "JSON string defining DLQ redrive policy"
  type        = string
  default     = null
}

# ------------------------------------------------------------------------------
# Resource Tagging
# ------------------------------------------------------------------------------
variable "tags" {
  description = "Tags for the queue"
  type        = map(string)
  default     = {}
}
