# ==============================================================================
# ALB Listener Module Variables
# ==============================================================================
# This module creates an ALB listener to handle incoming traffic

# ------------------------------------------------------------------------------
# Basic Listener Configuration
# ------------------------------------------------------------------------------
variable "name" {
  description = "Name tag for the listener"
  type        = string
}

variable "load_balancer_arn" {
  description = "ARN of the ALB"
  type        = string
}

variable "port" {
  description = "Listener port (80, 443, etc.)"
  type        = number
}

variable "protocol" {
  description = "Listener protocol (HTTP or HTTPS)"
  type        = string
}

# ------------------------------------------------------------------------------
# SSL/TLS Configuration
# ------------------------------------------------------------------------------
variable "ssl_policy" {
  description = "SSL policy for HTTPS"
  type        = string
  default     = null
}

variable "certificate_arn" {
  description = "ACM certificate ARN (for HTTPS only)"
  type        = string
  default     = null
}

# ------------------------------------------------------------------------------
# Listener Action Configuration
# ------------------------------------------------------------------------------
variable "default_action" {
  description = "Default action for the listener"
  type = object({
    type                = string
    target_group_arn    = optional(string)
    target_group_weight = optional(number, 1)
    path                = optional(string)
    query               = optional(string)
    port                = optional(string)
    protocol            = optional(string)
    status_code         = optional(string)
    enable_stickiness   = optional(bool, false)
    stickiness_duration = optional(number)
  })
}

# ------------------------------------------------------------------------------
# Resource Tagging
# ------------------------------------------------------------------------------
variable "tags" {
  description = "Extra tags to add"
  type        = map(string)
  default     = {}
}
