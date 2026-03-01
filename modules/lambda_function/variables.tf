# ==============================================================================
# Lambda Function Module Variables
# ==============================================================================
# This module creates an AWS Lambda function with configurable settings

# ------------------------------------------------------------------------------
# Basic Function Configuration
# ------------------------------------------------------------------------------
variable "function_name" {
  type        = string
  description = "Name of the Lambda function"
}

variable "role_arn" {
  type        = string
  description = "ARN of the IAM role for the Lambda function"
}

variable "runtime" {
  type        = string
  description = "Runtime environment for the Lambda function"
}

variable "handler" {
  type        = string
  description = "Function entrypoint in your code"
}

variable "description" {
  type        = string
  default     = null
  description = "Description of what your Lambda function does"
}

# ------------------------------------------------------------------------------
# Deployment Package Configuration
# ------------------------------------------------------------------------------
variable "filename" {
  type        = string
  default     = null
  description = "Path to the function's deployment package within the local filesystem"
}

variable "s3_bucket" {
  type        = string
  default     = null
  description = "S3 bucket location containing the function's deployment package"
}

variable "s3_key" {
  type        = string
  default     = null
  description = "S3 key of an object containing the function's deployment package"
}

variable "s3_object_version" {
  type        = string
  default     = null
  description = "Object version containing the function's deployment package"
}

variable "image_uri" {
  type        = string
  default     = null
  description = "ECR image URI containing the function's deployment package"
}

variable "package_type" {
  type        = string
  default     = "Zip"
  description = "Lambda deployment package type (Zip or Image)"
}

variable "source_code_hash" {
  type        = string
  default     = null
  description = "Base64-encoded representation of raw SHA-256 sum of the zip file"
}

# ------------------------------------------------------------------------------
# Runtime Configuration
# ------------------------------------------------------------------------------
variable "architectures" {
  type        = list(string)
  default     = []
  description = "Instruction set architecture for the function (x86_64 or arm64)"
}

variable "memory_size" {
  type        = number
  default     = null
  description = "Amount of memory in MB your Lambda function can use at runtime"
}

variable "timeout" {
  type        = number
  default     = null
  description = "Amount of time your Lambda function has to run in seconds"
}

variable "ephemeral_storage_size" {
  type        = number
  default     = null
  description = "Amount of ephemeral storage (/tmp) in MB your Lambda function can use"
}

variable "layers" {
  type        = list(string)
  default     = []
  description = "List of Lambda Layer Version ARNs to attach to your Lambda function"
}

# ------------------------------------------------------------------------------
# Execution Configuration
# ------------------------------------------------------------------------------
variable "publish" {
  type        = bool
  default     = false
  description = "Whether to publish creation/change as new Lambda function version"
}

variable "reserved_concurrent_executions" {
  type        = number
  default     = null
  description = "Amount of reserved concurrent executions for this Lambda function"
}

variable "kms_key_arn" {
  type        = string
  default     = null
  description = "ARN of the KMS key used to encrypt your function's environment variables"
}

# ------------------------------------------------------------------------------
# VPC Configuration
# ------------------------------------------------------------------------------
variable "vpc_subnet_ids" {
  type        = list(string)
  default     = []
  description = "List of subnet IDs associated with the Lambda function"
}

variable "vpc_security_group_ids" {
  type        = list(string)
  default     = []
  description = "List of security group IDs associated with the Lambda function"
}

# ------------------------------------------------------------------------------
# Environment Configuration
# ------------------------------------------------------------------------------
variable "environment_variables" {
  type        = map(string)
  default     = {}
  description = "Map of environment variables that are accessible from the function code"
}

# ------------------------------------------------------------------------------
# Advanced Configuration
# ------------------------------------------------------------------------------
variable "file_system_config" {
  type = list(object({
    arn              = string
    local_mount_path = string
  }))
  default     = []
  description = "Connection settings for an EFS file system"
}

variable "dead_letter_config" {
  type = list(object({
    target_arn = string
  }))
  default     = []
  description = "Dead letter queue configuration that specifies the queue or topic"
}

variable "tracing_config" {
  type = list(object({
    mode = string
  }))
  default     = []
  description = "Configuration for AWS X-Ray tracing"
}

# ------------------------------------------------------------------------------
# Resource Tagging
# ------------------------------------------------------------------------------
variable "tags" {
  type        = map(string)
  default     = {}
  description = "Map of tags to assign to the Lambda function"
}
