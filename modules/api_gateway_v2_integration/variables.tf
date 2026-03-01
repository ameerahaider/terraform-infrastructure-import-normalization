# ==============================================================================
# API Gateway v2 Integration Module Variables
# ==============================================================================
# This module creates an integration for API Gateway v2 to connect to backend services

# ------------------------------------------------------------------------------
# Integration Configuration
# ------------------------------------------------------------------------------
variable "api_id" {
  type        = string
  description = "ID of the API Gateway v2 API"
}

variable "integration_type" {
  type        = string
  description = "Integration type (AWS_PROXY, HTTP_PROXY, AWS, HTTP, MOCK)"
}

variable "integration_uri" {
  type        = string
  description = "URI of the integration endpoint"
}

variable "integration_method" {
  type        = string
  default     = "POST"
  description = "HTTP method for the integration"
}
