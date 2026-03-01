# ==============================================================================
# SNS Subscription Module Variables
# ==============================================================================
# This module creates an SNS subscription to deliver messages to various endpoints

# ------------------------------------------------------------------------------
# Basic Subscription Configuration
# ------------------------------------------------------------------------------
variable "topic_arn" {
  description = "ARN of the SNS topic to subscribe to."
  type        = string
}

variable "protocol" {
  description = "Subscription protocol (email, sms, sqs, lambda, http, https, etc.)."
  type        = string
}

variable "endpoint" {
  description = "Endpoint for the subscription (email, SQS ARN, Lambda ARN, etc.)."
  type        = string
}

# ------------------------------------------------------------------------------
# Message Delivery Configuration
# ------------------------------------------------------------------------------
variable "raw_message_delivery" {
  description = "Whether to enable raw message delivery."
  type        = bool
  default     = false
}

variable "filter_policy" {
  description = "Filter policy JSON string."
  type        = string
  default     = null
}

variable "redrive_policy" {
  description = "Redrive policy JSON string (for SQS subscriptions)."
  type        = string
  default     = null
}

# ------------------------------------------------------------------------------
# Confirmation Configuration
# ------------------------------------------------------------------------------
variable "endpoint_auto_confirms" {
  description = "Whether the endpoint auto-confirms subscription"
  type        = bool
  default     = null
}

variable "confirmation_timeout_in_minutes" {
  description = "Timeout for subscription confirmation in minutes"
  type        = number
  default     = null
}

