# ==============================================================================
# Application Load Balancer Resource
# ==============================================================================
# Creates an Application Load Balancer for distributing incoming traffic

resource "aws_lb" "this" {
  # Basic ALB configuration
  name               = var.name
  load_balancer_type = "application"
  security_groups    = var.security_groups
  subnets            = var.subnets

  # Protection settings
  enable_deletion_protection = var.enable_deletion_protection

  # Header and traffic handling configuration
  drop_invalid_header_fields                  = var.drop_invalid_header_fields
  enable_tls_version_and_cipher_suite_headers = var.enable_tls_version_and_cipher_suite_headers
  enable_xff_client_port                      = var.enable_xff_client_port

  # Connection timeout configuration
  idle_timeout = var.idle_timeout

  # Access logging configuration
  access_logs {
    bucket  = var.access_logs_bucket
    enabled = true
    prefix  = var.access_logs_prefix
  }

  # Resource tagging
  tags = var.tags
}
