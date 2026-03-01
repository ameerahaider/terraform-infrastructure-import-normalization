# ==============================================================================
# Network Load Balancer Module Outputs
# ==============================================================================
# Outputs for the Network Load Balancer resource

# ------------------------------------------------------------------------------
# NLB Identifiers
# ------------------------------------------------------------------------------
output "nlb_arn" {
  description = "ARN of the Network Load Balancer"
  value       = aws_lb.this.arn
}

output "nlb_dns_name" {
  description = "DNS name of the Network Load Balancer"
  value       = aws_lb.this.dns_name
}

output "nlb_zone_id" {
  description = "Zone ID of the Network Load Balancer"
  value       = aws_lb.this.zone_id
}

# Alias for compatibility
output "dns_name" {
  description = "DNS name of the Network Load Balancer (alias)"
  value       = aws_lb.this.dns_name
}