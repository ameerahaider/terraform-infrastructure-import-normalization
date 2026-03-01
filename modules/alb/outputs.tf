# ==============================================================================
# Application Load Balancer Module Outputs
# ==============================================================================
# Outputs for the ALB resource

# ------------------------------------------------------------------------------
# ALB Identifiers
# ------------------------------------------------------------------------------
output "alb_id" {
  value       = aws_lb.this.id
  description = "ID of the Application Load Balancer"
}

output "alb_arn" {
  value       = aws_lb.this.arn
  description = "ARN of the Application Load Balancer"
}

# ------------------------------------------------------------------------------
# ALB Network Information
# ------------------------------------------------------------------------------
output "dns_name" {
  value       = aws_lb.this.dns_name
  description = "DNS name of the Application Load Balancer"
}
