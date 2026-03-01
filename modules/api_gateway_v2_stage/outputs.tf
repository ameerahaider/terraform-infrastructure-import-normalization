# ==============================================================================
# API Gateway v2 Stage Module Outputs
# ==============================================================================
# Outputs for the API Gateway v2 stage resource

# ------------------------------------------------------------------------------
# Stage ID
# ------------------------------------------------------------------------------
output "id" {
  value       = aws_apigatewayv2_stage.this.id
  description = "ID of the API Gateway v2 stage"
}
