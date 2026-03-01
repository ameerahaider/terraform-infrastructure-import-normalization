# ==============================================================================
# EC2 Instance Module Variables
# ==============================================================================
# This module creates an EC2 instance with configurable settings

# ------------------------------------------------------------------------------
# Basic Instance Configuration
# ------------------------------------------------------------------------------
variable "ami_id" {
  description = "AMI ID for the instance"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "Key pair name to SSH into the instance"
  type        = string
  default     = null
}

variable "instance_name" {
  description = "Name tag for the instance"
  type        = string
}

# ------------------------------------------------------------------------------
# Network Configuration
# ------------------------------------------------------------------------------
variable "subnet_id" {
  description = "Subnet ID where the instance will be launched"
  type        = string
}

variable "security_group_ids" {
  description = "List of security group IDs"
  type        = list(string)
  default     = []
}

variable "associate_public_ip" {
  description = "Whether to associate a public IP"
  type        = bool
  default     = false
}

# ------------------------------------------------------------------------------
# IAM and User Data Configuration
# ------------------------------------------------------------------------------
variable "iam_instance_profile" {
  description = "IAM instance profile name to attach"
  type        = string
  default     = null
}

variable "user_data" {
  description = "User data script to launch instance with"
  type        = string
  default     = null
}

variable "user_data_replace_on_change" {
  type        = string
  default     = null
  description = "Whether to replace the instance when user data changes"
}

# ------------------------------------------------------------------------------
# Storage Configuration
# ------------------------------------------------------------------------------
variable "root_volume_size" {
  description = "Root volume size in GB"
  type        = number
  default     = 8
}

variable "root_volume_type" {
  description = "Root volume type (gp2, gp3, io1, etc.)"
  type        = string
  default     = "gp3"
}

variable "delete_on_termination" {
  description = "Whether root volume is deleted on instance termination"
  type        = bool
  default     = true
}

variable "volume_encrypted" {
  description = "Encrypt the root volume"
  type        = bool
  default     = true
}

# ------------------------------------------------------------------------------
# Launch Template Configuration
# ------------------------------------------------------------------------------
variable "launch_template_id" {
  description = "Optional Launch Template ID to use for the instance"
  type        = string
  default     = null
}

variable "launch_template_version" {
  description = "Optional Launch Template version (defaults to latest if not set)"
  type        = string
  default     = "$Latest"
}

# ------------------------------------------------------------------------------
# Resource Tagging
# ------------------------------------------------------------------------------
variable "tags" {
  description = "Additional tags to apply"
  type        = map(string)
  default     = {}
}
