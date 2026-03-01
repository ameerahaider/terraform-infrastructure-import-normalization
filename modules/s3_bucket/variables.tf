# ==============================================================================
# S3 Bucket Module Variables
# ==============================================================================
# This module creates an S3 bucket with configurable security and logging settings

# ------------------------------------------------------------------------------
# Basic Bucket Configuration
# ------------------------------------------------------------------------------
variable "bucket_name" {
  description = "Name of the S3 bucket. Must be globally unique."
  type        = string
}

variable "force_destroy" {
  description = "Delete all objects from the bucket when destroying (true for non-production buckets)."
  type        = bool
  default     = false
}

variable "versioning" {
  description = "Enable versioning (true/false)."
  type        = bool
  default     = false
}

variable "acl" {
  description = "Canned ACL to apply. Set null to disable."
  type        = string
  default     = null
}

# ------------------------------------------------------------------------------
# Encryption Configuration
# ------------------------------------------------------------------------------
variable "enable_encryption" {
  description = "Enable server-side encryption for the bucket."
  type        = bool
  default     = true
}

variable "sse_algorithm" {
  description = "The encryption algorithm to use (AES256 or aws:kms)."
  type        = string
  default     = "AES256"
}

variable "kms_master_key_id" {
  description = "KMS key ARN/ID if using aws:kms for encryption."
  type        = string
  default     = null
}

variable "bucket_key_enabled" {
  type        = bool
  default     = null
  description = "Whether to use Amazon S3 Bucket Keys for SSE-KMS"
}

# ------------------------------------------------------------------------------
# Public Access Block Configuration
# ------------------------------------------------------------------------------
variable "block_public_acls" {
  description = "Whether Amazon S3 should block public ACLs for this bucket."
  type        = bool
  default     = true
}

variable "block_public_policy" {
  description = "Whether Amazon S3 should block public bucket policies for this bucket."
  type        = bool
  default     = true
}

variable "ignore_public_acls" {
  description = "Whether Amazon S3 should ignore public ACLs for this bucket."
  type        = bool
  default     = true
}

variable "restrict_public_buckets" {
  description = "Whether Amazon S3 should restrict public bucket policies for this bucket."
  type        = bool
  default     = true
}

# ------------------------------------------------------------------------------
# Access Logging Configuration
# ------------------------------------------------------------------------------
variable "logging_enabled" {
  description = "Enable access logging for the bucket."
  type        = bool
  default     = false
}

variable "logging_target_bucket" {
  description = "The name of the bucket where logs should be delivered. Required if logging_enabled = true."
  type        = string
  default     = null
}

variable "logging_target_prefix" {
  description = "Prefix for all log object keys. Only used if logging_enabled = true."
  type        = string
  default     = null
}

# ------------------------------------------------------------------------------
# Bucket Policy Configuration
# ------------------------------------------------------------------------------
variable "bucket_policy" {
  description = "JSON string of the bucket policy to attach (set to null to disable)"
  type        = string
  default     = null
}

# ------------------------------------------------------------------------------
# Resource Tagging
# ------------------------------------------------------------------------------
variable "tags" {
  description = "Tags to apply to the bucket."
  type        = map(string)
  default     = {}
}
