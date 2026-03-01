# ==============================================================================
# Target Group Module Variables
# ==============================================================================
# This module creates an ALB/NLB target group with configurable health checks

# ------------------------------------------------------------------------------
# Basic Target Group Configuration
# ------------------------------------------------------------------------------
variable "name" {
  description = "Name of the target group"
  type        = string
}

variable "port" {
  description = "Port the target group listens on"
  type        = number
}

variable "protocol" {
  description = "Protocol for routing traffic (HTTP, HTTPS, TCP, TLS, UDP)"
  type        = string
  default     = "HTTP"
}

variable "target_type" {
  description = "Target type: instance, ip, or lambda"
  type        = string
  default     = "instance"
}

variable "vpc_id" {
  description = "VPC ID in which the target group is created"
  type        = string
}

variable "deregistration_delay" {
  description = "Time in seconds for deregistration delay"
  type        = number
  default     = 300
}

# ------------------------------------------------------------------------------
# Health Check Configuration
# ------------------------------------------------------------------------------
variable "health_check_enabled" {
  description = "Whether health checks are enabled"
  type        = bool
  default     = true
}

variable "health_check_interval" {
  description = "Time between health checks (seconds)"
  type        = number
  default     = 30
}

variable "health_check_path" {
  description = "Path for HTTP/HTTPS health check"
  type        = string
  default     = null
}

variable "health_check_port" {
  description = "Port to use for health check"
  type        = string
  default     = "traffic-port"
}

variable "health_check_protocol" {
  description = "Protocol for health check (HTTP, HTTPS, TCP)"
  type        = string
  default     = "HTTP"
}

variable "health_check_timeout" {
  description = "Timeout for health check (seconds)"
  type        = number
  default     = 5
}

variable "healthy_threshold" {
  description = "Number of successes before instance is healthy"
  type        = number
  default     = 5
}

variable "unhealthy_threshold" {
  description = "Number of failures before instance is unhealthy"
  type        = number
  default     = 2
}

variable "health_check_matcher" {
  description = "HTTP code to use for success (only for HTTP/HTTPS)"
  type        = string
  default     = null
}

# ------------------------------------------------------------------------------
# Stickiness Configuration
# ------------------------------------------------------------------------------
variable "stickiness_enabled" {
  description = "Enable sticky sessions"
  type        = bool
  default     = false
}

variable "stickiness_type" {
  description = "Type of sticky sessions (lb_cookie)"
  type        = string
  default     = "lb_cookie"
}

variable "stickiness_cookie_duration" {
  description = "Duration for cookie-based stickiness"
  type        = number
  default     = 86400
}

# ------------------------------------------------------------------------------
# Resource Tagging
# ------------------------------------------------------------------------------
variable "tags" {
  description = "Additional tags to apply to the target group"
  type        = map(string)
  default     = {}
}
