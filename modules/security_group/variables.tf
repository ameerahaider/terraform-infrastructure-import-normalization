# ==============================================================================
# Security Group Module Variables
# ==============================================================================
# This module creates a security group with configurable ingress and egress rules

# ------------------------------------------------------------------------------
# Basic Security Group Configuration
# ------------------------------------------------------------------------------
variable "vpc_id" {
  type        = string
  description = "ID of the VPC where the security group will be created"
}

variable "name" {
  type        = string
  description = "Name of the security group"
}

variable "description" {
  type        = string
  description = "Description of the security group"
}

# ------------------------------------------------------------------------------
# Security Group Rules Configuration
# ------------------------------------------------------------------------------
variable "ingress_rules" {
  type = list(object({
    from_port       = number
    to_port         = number
    protocol        = string
    self            = optional(bool)
    description     = optional(string)
    cidr_blocks     = optional(list(string))
    security_groups = optional(list(string))
  }))
  description = "List of ingress rules for the security group"
}

variable "egress_rules" {
  type = list(object({
    from_port       = number
    to_port         = number
    protocol        = string
    self            = optional(bool)
    description     = optional(string)
    cidr_blocks     = optional(list(string))
    security_groups = optional(list(string))
  }))
  description = "List of egress rules for the security group"
}

# ------------------------------------------------------------------------------
# Resource Tagging
# ------------------------------------------------------------------------------
variable "tags" {
  description = "Tags to apply to the security group"
  type        = map(string)
  default     = {}
}
