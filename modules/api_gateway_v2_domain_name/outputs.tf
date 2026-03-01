# ==============================================================================
# API Gateway v2 Domain Name Module Outputs
# ==============================================================================
# Outputs for the API Gateway v2 domain name resource

# ------------------------------------------------------------------------------
# Domain Name ID
# ------------------------------------------------------------------------------
output "id" {
  value       = aws_apigatewayv2_domain_name.this.id
  description = "ID of the API Gateway v2 domain name"
}
