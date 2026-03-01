# ==============================================================================
# ACM Certificate Module Variables
# ==============================================================================
# This module creates an ACM certificate for SSL/TLS encryption

# ------------------------------------------------------------------------------
# Certificate Configuration
# ------------------------------------------------------------------------------
variable "domain_name" {
  type        = string
  description = "The domain name for which to create the SSL certificate (e.g., api.courtneysessions.com)"
}

variable "validation_method" {
  type        = string
  description = "Method to use for certificate validation (DNS or EMAIL)"
}

variable "key_algorithm" {
  type        = string
  description = "Key algorithm for the certificate (RSA_2048, RSA_4096, EC_prime256v1, EC_secp384r1)"
}

# ------------------------------------------------------------------------------
# Resource Tagging
# ------------------------------------------------------------------------------
variable "tags" {
  type        = map(string)
  description = "Tags to apply to the ACM certificate and related resources for cost tracking and resource management"
  default     = {}
}
