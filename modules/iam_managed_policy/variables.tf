# ==============================================================================
# IAM Managed Policy Module Variables
# ==============================================================================
# This module creates an IAM managed policy with custom permissions

# ------------------------------------------------------------------------------
# Policy Configuration
# ------------------------------------------------------------------------------
variable "name" {
  type        = string
  description = "Name of the IAM managed policy"
}

variable "policy" {
  type        = string
  description = "JSON policy document for the managed policy"
}

variable "policy_path" {
  type        = string
  default     = "/"
  description = "Path in which to create the policy"
}

# ------------------------------------------------------------------------------
# Resource Tagging
# ------------------------------------------------------------------------------
variable "tags" {
  description = "Tags to apply to the IAM managed policy"
  type        = map(string)
  default     = {}
}


