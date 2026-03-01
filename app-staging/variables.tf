# ==============================================================================
# Variables: Infrastructure Normalization
# ==============================================================================

variable "project_name" {
  type        = string
  description = "Project name used for resource naming"
}

variable "environment" {
  type        = string
  description = "Environment name (e.g., prod, stage, dev)"
}

variable "region" {
  type        = string
  description = "AWS region for resource deployment"
}

variable "availability_zones" {
  type        = list(string)
  description = "List of availability zones"
}

variable "vpc_id" {
  type        = string
  description = "ID of the existing VPC to import resources into"
}

variable "private_subnets_id" {
  type        = list(string)
  description = "List of private subnet IDs"
}

variable "ami_subnet_id" {
  type        = string
  description = "Subnet ID for management instances"
}

# ------------------------------------------------------------------------------
# Security Groups Configuration
# ------------------------------------------------------------------------------
variable "security_groups" {
  type = map(object({
    name        = string
    description = string
    ingress_rules = list(object({
      from_port       = number
      to_port         = number
      protocol        = string
      self            = optional(bool)
      description     = optional(string)
      cidr_blocks     = optional(list(string))
      security_groups = optional(list(string))
    }))
    egress_rules = list(object({
      from_port       = number
      to_port         = number
      protocol        = string
      self            = optional(bool)
      description     = optional(string)
      cidr_blocks     = optional(list(string))
      security_groups = optional(list(string))
    }))
    custom_tags = optional(map(string), {})
  }))
  description = "Map of security group configurations"
}

# ------------------------------------------------------------------------------
# S3 Buckets Configuration
# ------------------------------------------------------------------------------
variable "s3_buckets" {
  type = map(object({
    bucket_name       = string
    force_destroy     = bool
    versioning        = bool
    enable_encryption = bool
    sse_algorithm     = string
    logging_enabled   = bool
    bucket_policy     = optional(string)
    custom_tags       = map(string)
  }))
  description = "Map of S3 bucket configurations"
}

# ------------------------------------------------------------------------------
# EC2 Instances Configuration
# ------------------------------------------------------------------------------
variable "ec2_instances" {
  type = map(object({
    instance_name               = string
    ami_id                      = string
    instance_type               = string
    key_name                    = string
    associate_public_ip         = bool
    user_data_replace_on_change = bool
    custom_tags                 = optional(map(string), {})
  }))
  description = "Map of EC2 instance configurations"
}

# ------------------------------------------------------------------------------
# IAM Roles Configuration
# ------------------------------------------------------------------------------
variable "iam_roles" {
  description = "Map of IAM role configurations"
  type = map(object({
    role_name             = string
    role_path             = optional(string, "/")
    assume_role_policy    = string
    instance_profile_name = optional(string)
    description           = optional(string, null)
    custom_policies = optional(list(object({
      name        = string
      policy_path = optional(string, "/")
      policy      = string
    })), [])
    inline_policies = optional(list(object({
      name   = string
      policy = string
    })), [])
    aws_managed_policies = optional(list(string), [])
    custom_tags          = optional(map(string), {})
  }))
  default = {}
}

variable "tags" {
  description = "Common tags to apply to all resources"
  type        = map(string)
  default     = {}
}
