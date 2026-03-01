# ==============================================================================
# IAM Role Module Variables
# ==============================================================================
# This module creates an IAM role with configurable assume role policy

# ------------------------------------------------------------------------------
# Basic Role Configuration
# ------------------------------------------------------------------------------
variable "role_name" {
  type        = string
  description = "Name of the IAM role"
}

variable "description" {
  type        = string
  default     = null
  description = "Description of the IAM role"
}

variable "role_path" {
  type        = string
  default     = "/"
  description = "Path in which to create the role"
}

# ------------------------------------------------------------------------------
# Role Policy Configuration
# ------------------------------------------------------------------------------
variable "assume_role_policy" {
  type        = string
  description = "JSON policy document for the assume role policy"
}

# ------------------------------------------------------------------------------
# Resource Tagging
# ------------------------------------------------------------------------------
variable "tags" {
  description = "Tags to apply to the IAM role"
  type        = map(string)
  default     = {}
}
