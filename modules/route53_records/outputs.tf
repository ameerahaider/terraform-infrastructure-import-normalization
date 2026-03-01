# ==============================================================================
# Route53 Records Module Outputs
# ==============================================================================
# Outputs for the Route53 records resource

# ------------------------------------------------------------------------------
# DNS Record Information
# ------------------------------------------------------------------------------
output "record_fqdns" {
  description = "The FQDNs of all records created"
  value       = [for r in aws_route53_record.this : r.fqdn]
}
