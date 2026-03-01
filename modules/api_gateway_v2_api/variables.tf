# ==============================================================================
# API Gateway v2 API Module Variables
# ==============================================================================
# This module creates an API Gateway v2 API for HTTP or WebSocket APIs

# ------------------------------------------------------------------------------
# Basic API Configuration
# ------------------------------------------------------------------------------
variable "name" {
  type        = string
  description = "Name of the API Gateway v2 API"
}

variable "protocol_type" {
  type        = string
  default     = "HTTP"
  description = "Protocol type for the API Gateway (HTTP or WEBSOCKET)"
}

variable "description" {
  type        = string
  default     = null
  description = "Description of the API Gateway v2 API"
}

# ------------------------------------------------------------------------------
# API Endpoint Configuration
# ------------------------------------------------------------------------------
variable "disable_execute_api_endpoint" {
  type        = bool
  default     = null
  description = "Whether to disable the default execute-api endpoint"
}
