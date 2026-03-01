# ==============================================================================
# API Gateway v2 Route Module Variables
# ==============================================================================
# This module creates routes for API Gateway v2 to define request routing

# ------------------------------------------------------------------------------
# Route Configuration
# ------------------------------------------------------------------------------
variable "api_id" {
  type        = string
  description = "ID of the API Gateway v2 API"
}

variable "route_key" {
  type        = string
  description = "Route key for the route (e.g., 'GET /users', 'POST /orders')"
}

variable "target_integration_id" {
  type        = string
  description = "ID of the integration to route requests to"
}

