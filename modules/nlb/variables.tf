# ==============================================================================
# Network Load Balancer Module Variables
# ==============================================================================
# This module creates a Network Load Balancer for TCP/UDP traffic

# ------------------------------------------------------------------------------
# Basic NLB Configuration
# ------------------------------------------------------------------------------
variable "name" {
  description = "Name of the load balancer"
  type        = string
}

variable "subnets" {
  description = "List of subnet IDs"
  type        = list(string)
}

variable "internal" {
  description = "Whether the load balancer is internal"
  type        = bool
  default     = false
}

variable "enable_deletion_protection" {
  description = "Enable deletion protection"
  type        = bool
  default     = false
}

# ------------------------------------------------------------------------------
# Access Logging Configuration
# ------------------------------------------------------------------------------
variable "access_logs_bucket" {
  description = "S3 bucket for access logs"
  type        = string
}

variable "access_logs_prefix" {
  description = "S3 prefix for access logs"
  type        = string
}

# ------------------------------------------------------------------------------
# Resource Tagging
# ------------------------------------------------------------------------------
variable "tags" {
  description = "Tags to apply to the load balancer"
  type        = map(string)
  default     = {}
}