# ==============================================================================
# IAM Role Policy Module Variables
# ==============================================================================
# This module creates an inline policy attached to an IAM role

# ------------------------------------------------------------------------------
# Policy Configuration
# ------------------------------------------------------------------------------
variable "name" {
  type        = string
  description = "Name of the IAM role policy"
}

variable "role_id" {
  type        = string
  description = "ID of the IAM role to attach the policy to"
}

variable "policy" {
  type        = string
  description = "JSON policy document for the role policy"
}
