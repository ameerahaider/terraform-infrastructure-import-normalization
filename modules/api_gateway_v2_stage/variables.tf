# ==============================================================================
# API Gateway v2 Stage Module Variables
# ==============================================================================
# This module creates a deployment stage for API Gateway v2

# ------------------------------------------------------------------------------
# Stage Configuration
# ------------------------------------------------------------------------------
variable "api_id" {
  type        = string
  description = "ID of the API Gateway v2 API"
}

variable "name" {
  type        = string
  description = "Name of the API Gateway v2 stage"
}

variable "auto_deploy" {
  type        = bool
  default     = true
  description = "Whether to automatically deploy the stage when the API configuration changes"
}
