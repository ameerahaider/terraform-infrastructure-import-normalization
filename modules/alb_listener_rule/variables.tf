# ==============================================================================
# ALB Listener Rule Module Variables
# ==============================================================================
# This module creates ALB listener rules for advanced traffic routing

# ------------------------------------------------------------------------------
# Basic Rule Configuration
# ------------------------------------------------------------------------------
variable "listener_arn" {
  description = "ARN of the ALB listener"
  type        = string
}

variable "priority" {
  description = "Rule priority (must be unique per listener)"
  type        = number
}

# ------------------------------------------------------------------------------
# Rule Actions Configuration
# ------------------------------------------------------------------------------
variable "actions" {
  description = "List of actions"
  type = list(object({
    type             = string
    order            = optional(number)
    target_group_arn = optional(string)
    redirect = optional(object({
      host        = optional(string)
      path        = optional(string)
      port        = optional(string)
      protocol    = optional(string)
      query       = optional(string)
      status_code = string
    }))
    fixed_response = optional(object({
      content_type = string
      message_body = optional(string)
      status_code  = optional(string)
    }))
  }))
}

# ------------------------------------------------------------------------------
# Rule Conditions Configuration
# ------------------------------------------------------------------------------
variable "conditions" {
  description = "List of conditions"
  type = list(object({
    host_header = optional(object({
      values = list(string)
    }))
    path_pattern = optional(object({
      values = list(string)
    }))
    http_header = optional(object({
      http_header_name = string
      values           = list(string)
    }))
    http_request_method = optional(object({
      values = list(string)
    }))
  }))
}

# ------------------------------------------------------------------------------
# Resource Tagging
# ------------------------------------------------------------------------------
variable "tags" {
  description = "Extra tags"
  type        = map(string)
  default     = {}
}
