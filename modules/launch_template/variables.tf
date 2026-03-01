# ==============================================================================
# Launch Template Module Variables
# ==============================================================================
# This module creates an EC2 launch template for Auto Scaling Groups

# ------------------------------------------------------------------------------
# Basic Template Configuration
# ------------------------------------------------------------------------------
variable "name_prefix" {
  description = "Prefix for the launch template name (optional). Mutually exclusive with launch_template_name"
  type        = string
  default     = null
}

variable "description" {
  description = "Description of the launch template"
  type        = string
  default     = null
}

variable "launch_template_name" {
  description = "Name tag for instances created with this template"
  type        = string
}

# ------------------------------------------------------------------------------
# Instance Configuration
# ------------------------------------------------------------------------------
variable "ami_id" {
  description = "AMI ID for the instance"
  type        = string
}

variable "instance_type" {
  description = "Instance type"
  type        = string
}

variable "key_name" {
  description = "Key pair name"
  type        = string
  default     = null
}

variable "security_group_ids" {
  description = "Security group IDs"
  type        = list(string)
  default     = []
}

variable "user_data" {
  description = "Base64 encoded user data script"
  type        = string
  default     = null
}

variable "iam_instance_profile" {
  description = "IAM instance profile name"
  type        = string
  default     = null
}

# ------------------------------------------------------------------------------
# Storage Configuration
# ------------------------------------------------------------------------------
variable "root_device_name" {
  description = "Root device name"
  type        = string
  default     = "null"
}

variable "root_volume_size" {
  description = "Root volume size in GB"
  type        = number
  default     = null
}

variable "root_volume_type" {
  description = "Root volume type"
  type        = string
  default     = "null"
}

variable "delete_on_termination" {
  description = "Delete root volume on termination"
  type        = bool
  default     = null
}

variable "volume_encrypted" {
  description = "Encrypt root volume"
  type        = bool
}

variable "extra_volumes" {
  description = "Optional list of extra volumes"
  type = list(object({
    device_name           = string
    volume_size           = number
    volume_type           = string
    delete_on_termination = bool
    encrypted             = bool
  }))
  default = []
}

# ------------------------------------------------------------------------------
# Resource Tagging
# ------------------------------------------------------------------------------
variable "tags" {
  description = "Additional tags"
  type        = map(string)
  default     = {}
}
