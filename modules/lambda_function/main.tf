# ==============================================================================
# Lambda Function Resource
# ==============================================================================
# Creates an AWS Lambda function with configurable runtime and deployment options

resource "aws_lambda_function" "this" {
  # Basic function configuration
  function_name = var.function_name
  role          = var.role_arn
  runtime       = var.runtime
  handler       = var.handler


  # Deployment package configuration
  filename          = var.filename          # Local file path
  s3_bucket         = var.s3_bucket         # S3 bucket for deployment package
  s3_key            = var.s3_key            # S3 object key
  s3_object_version = var.s3_object_version # S3 object version
  image_uri         = var.image_uri         # ECR image URI
  package_type      = var.package_type      # Zip or Image

  # Function runtime configuration
  architectures                  = length(var.architectures) > 0 ? var.architectures : null
  memory_size                    = var.memory_size
  timeout                        = var.timeout
  description                    = var.description
  publish                        = var.publish
  reserved_concurrent_executions = var.reserved_concurrent_executions
  kms_key_arn                    = var.kms_key_arn
  layers                         = length(var.layers) > 0 ? var.layers : null
  source_code_hash               = var.source_code_hash

  # Ephemeral storage configuration
  dynamic "ephemeral_storage" {
    for_each = var.ephemeral_storage_size != null ? [1] : []
    content {
      size = var.ephemeral_storage_size
    }
  }

  # VPC configuration (optional)
  dynamic "vpc_config" {
    for_each = length(var.vpc_subnet_ids) > 0 && length(var.vpc_security_group_ids) > 0 ? [1] : []
    content {
      subnet_ids         = var.vpc_subnet_ids
      security_group_ids = var.vpc_security_group_ids
    }
  }

  # Environment variables configuration (optional)
  dynamic "environment" {
    for_each = length(var.environment_variables) > 0 ? [1] : []
    content {
      variables = var.environment_variables
    }
  }

  # EFS file system configuration (optional)
  dynamic "file_system_config" {
    for_each = var.file_system_config
    content {
      arn              = file_system_config.value.arn
      local_mount_path = file_system_config.value.local_mount_path
    }
  }

  # Dead letter queue configuration (optional)
  dynamic "dead_letter_config" {
    for_each = var.dead_letter_config
    content {
      target_arn = dead_letter_config.value.target_arn
    }
  }

  # X-Ray tracing configuration (optional)
  dynamic "tracing_config" {
    for_each = var.tracing_config
    content {
      mode = tracing_config.value.mode
    }
  }

  # Resource tagging
  tags = var.tags
}
