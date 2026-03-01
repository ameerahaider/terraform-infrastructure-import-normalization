# ==============================================================================
# SNS Topic Module Variables
# ==============================================================================
# This module creates an SNS topic for message publishing and subscriptions

# ------------------------------------------------------------------------------
# Basic Topic Configuration
# ------------------------------------------------------------------------------
variable "name" {
  description = "Base name for the SNS topic. If fifo is true, .fifo will be appended automatically"
  type        = string
}

variable "display_name" {
  description = "Display name for the SNS topic"
  type        = string
  default     = null
}

# ------------------------------------------------------------------------------
# FIFO Configuration
# ------------------------------------------------------------------------------
variable "fifo" {
  description = "Whether this is a FIFO topic"
  type        = bool
  default     = false
}

variable "content_based_deduplication" {
  description = "For FIFO topics, enable content-based deduplication"
  type        = bool
  default     = false
}

# ------------------------------------------------------------------------------
# Security and Policy Configuration
# ------------------------------------------------------------------------------
variable "kms_master_key_id" {
  description = "KMS key ARN or ID for encryption. Null = AWS managed key"
  type        = string
  default     = null
}

variable "policy" {
  description = "JSON policy for the topic"
  type        = string
  default     = null
}

variable "delivery_policy" {
  description = "JSON delivery policy for the topic"
  type        = string
  default     = null
}

# ------------------------------------------------------------------------------
# Resource Tagging
# ------------------------------------------------------------------------------
variable "tags" {
  description = "Tags for the topic"
  type        = map(string)
  default     = {}
}
