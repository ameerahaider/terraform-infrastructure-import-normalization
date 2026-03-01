# ==============================================================================
# API Gateway v2 Route Module Outputs
# ==============================================================================
# Outputs for the API Gateway v2 route resource

# ------------------------------------------------------------------------------
# Route ID
# ------------------------------------------------------------------------------
output "id" {
  value       = aws_apigatewayv2_route.this.id
  description = "ID of the API Gateway v2 route"
}
