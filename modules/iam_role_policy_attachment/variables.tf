# ==============================================================================
# IAM Role Policy Attachment Module Variables
# ==============================================================================
# This module attaches an existing managed policy to an IAM role

# ------------------------------------------------------------------------------
# Attachment Configuration
# ------------------------------------------------------------------------------
variable "role_name" {
  type        = string
  description = "Name of the IAM role to attach the policy to"
}

variable "policy_arn" {
  type        = string
  description = "ARN of the IAM policy to attach to the role"
}

