# ==============================================================================
# Application Load Balancer Module Variables
# ==============================================================================
# This module creates an Application Load Balancer with configurable settings

# ------------------------------------------------------------------------------
# Basic ALB Configuration
# ------------------------------------------------------------------------------
variable "name" {
  type        = string
  default     = null
  description = "Name of the Application Load Balancer"
}

variable "vpc_id" {
  type        = string
  description = "VPC ID for the ALB"
}

variable "subnets" {
  type        = list(string)
  description = "Subnets for the ALB"
}

variable "security_groups" {
  type        = list(string)
  default     = []
  description = "Security groups for the ALB"
}

variable "internal" {
  type        = bool
  default     = false
  description = "Whether the load balancer is internal"
}

# ------------------------------------------------------------------------------
# ALB Behavior Configuration
# ------------------------------------------------------------------------------
variable "idle_timeout" {
  type        = number
  default     = 60
  description = "Time in seconds that the connection is allowed to be idle"
}

variable "enable_deletion_protection" {
  type        = string
  default     = false
  description = "Whether deletion protection is enabled for the load balancer"
}

variable "drop_invalid_header_fields" {
  type        = string
  default     = false
  description = "Whether HTTP headers with invalid header fields are removed by the load balancer"
}

variable "enable_tls_version_and_cipher_suite_headers" {
  type        = string
  default     = false
  description = "Whether the two headers are added to the client request before sending it to the target"
}

variable "enable_xff_client_port" {
  type        = string
  default     = false
  description = "Whether the X-Forwarded-Port header should preserve the source port"
}

# ------------------------------------------------------------------------------
# Access Logging Configuration
# ------------------------------------------------------------------------------
variable "access_logs_bucket" {
  type        = string
  default     = false
  description = "S3 bucket name for storing access logs"
}

variable "access_logs_prefix" {
  type        = string
  default     = false
  description = "S3 bucket prefix for access logs"
}

# ------------------------------------------------------------------------------
# Resource Tagging
# ------------------------------------------------------------------------------
variable "tags" {
  type        = map(string)
  default     = {}
  description = "Tags to apply to the ALB and related resources"
}
