# ==============================================================================
# API Gateway v2 Domain Name Module Variables
# ==============================================================================
# This module creates a custom domain name for API Gateway v2

# ------------------------------------------------------------------------------
# Domain Configuration
# ------------------------------------------------------------------------------
variable "domain_name" {
  type        = string
  description = "Domain name for the API Gateway v2 custom domain"
}

variable "certificate_arn" {
  type        = string
  description = "ARN of the ACM certificate for the custom domain"
}
