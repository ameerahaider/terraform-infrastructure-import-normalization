# ==============================================================================
# Route53 Hosted Zone Module Outputs
# ==============================================================================
# Outputs for the Route53 hosted zone resource

# ------------------------------------------------------------------------------
# Zone Identifiers
# ------------------------------------------------------------------------------
output "zone_id" {
  description = "The ID of the hosted zone"
  value       = aws_route53_zone.this.zone_id
}

output "arn" {
  description = "The ARN of the hosted zone"
  value       = aws_route53_zone.this.arn
}

# ------------------------------------------------------------------------------
# DNS Information
# ------------------------------------------------------------------------------
output "name_servers" {
  description = "A list of name servers for the hosted zone"
  value       = aws_route53_zone.this.name_servers
}
