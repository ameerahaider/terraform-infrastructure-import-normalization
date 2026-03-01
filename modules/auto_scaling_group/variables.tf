# ==============================================================================
# Auto Scaling Group Module Variables
# ==============================================================================

# ------------------------------------------------------------------------------
# Basic ASG Configuration
# ------------------------------------------------------------------------------
variable "asg_name" {
  description = "Name of the Auto Scaling Group"
  type        = string
}

variable "desired_capacity" {
  description = "Number of instances the ASG should launch initially"
  type        = number
  default     = 1
}

variable "min_size" {
  description = "Minimum number of instances"
  type        = number
  default     = 1
}

variable "max_size" {
  description = "Maximum number of instances"
  type        = number
  default     = 3
}

variable "subnet_ids" {
  description = "List of subnet IDs for the ASG"
  type        = list(string)
}

# ------------------------------------------------------------------------------
# Launch Template Configuration
# ------------------------------------------------------------------------------
variable "launch_template_id" {
  description = "Launch Template ID"
  type        = string
}

variable "launch_template_version" {
  description = "Launch Template Version"
  type        = string
  default     = "$Latest"
}

# ------------------------------------------------------------------------------
# Load Balancer Integration
# ------------------------------------------------------------------------------
variable "target_group_arns" {
  description = "Target group ARNs for ALB/NLB"
  type        = list(string)
  default     = []
}

# ------------------------------------------------------------------------------
# Health Check Configuration
# ------------------------------------------------------------------------------
variable "health_check_type" {
  description = "EC2 or ELB health checks"
  type        = string
  default     = "EC2"
}

variable "health_check_grace_period" {
  description = "Time (in seconds) after instance comes into service before checking health"
  type        = number
  default     = 300
}

# ------------------------------------------------------------------------------
# Resource Tagging
# ------------------------------------------------------------------------------
variable "tags" {
  description = "Additional tags to apply to the ASG"
  type        = map(string)
  default     = {}
}
