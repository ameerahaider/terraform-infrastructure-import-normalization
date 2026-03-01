# ==============================================================================
# ACM Certificate Module Outputs
# ==============================================================================
# Outputs for the ACM certificate resource

# ------------------------------------------------------------------------------
# Certificate ARN
# ------------------------------------------------------------------------------
output "acm_arn" {
  value       = aws_acm_certificate.this.arn
  description = "ARN of the ACM certificate"
}
