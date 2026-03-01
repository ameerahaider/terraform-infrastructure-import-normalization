# ==============================================================================
# API Gateway v2 Integration Module Outputs
# ==============================================================================
# Outputs for the API Gateway v2 integration resource

# ------------------------------------------------------------------------------
# Integration ID
# ------------------------------------------------------------------------------
output "id" {
  value       = aws_apigatewayv2_integration.this.id
  description = "ID of the API Gateway v2 integration"
}
