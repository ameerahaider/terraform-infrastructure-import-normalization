# ==============================================================================
# Route53 Hosted Zone Module Variables
# ==============================================================================
# This module creates a Route53 hosted zone for DNS management

# ------------------------------------------------------------------------------
# Hosted Zone Configuration
# ------------------------------------------------------------------------------
variable "domain_name" {
  description = "The DNS name of the hosted zone"
  type        = string
}

variable "comment" {
  description = "A comment for the hosted zone"
  type        = string
  default     = null
}

variable "force_destroy" {
  description = "Whether to destroy all records when deleting the hosted zone"
  type        = bool
}

# ------------------------------------------------------------------------------
# Resource Tagging
# ------------------------------------------------------------------------------
variable "tags" {
  description = "Additional tags to apply to the hosted zone"
  type        = map(string)
  default     = {}
}
