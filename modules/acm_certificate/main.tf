# ==============================================================================
# ACM Certificate Resource
# ==============================================================================
# Creates an SSL/TLS certificate for domain validation

resource "aws_acm_certificate" "this" {
  # Certificate configuration
  domain_name       = var.domain_name
  validation_method = var.validation_method # DNS or EMAIL validation
  key_algorithm     = var.key_algorithm     # Certificate key algorithm

  # Resource tagging
  tags = var.tags

  # Lifecycle management - create new certificate before destroying old one
  lifecycle {
    create_before_destroy = true
  }
}
