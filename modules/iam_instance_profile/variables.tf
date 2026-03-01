# ==============================================================================
# IAM Instance Profile Module Variables
# ==============================================================================
# This module creates an IAM instance profile for EC2 instances

# ------------------------------------------------------------------------------
# Instance Profile Configuration
# ------------------------------------------------------------------------------
variable "name" {
  type        = string
  description = "Name of the IAM instance profile"
}

variable "role" {
  type        = string
  description = "Name of the IAM role to associate with the instance profile"
}
