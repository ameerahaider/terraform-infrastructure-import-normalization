# ==============================================================================
# API Gateway v2 Integration Resource
# ==============================================================================
# Creates an integration to connect API Gateway v2 to backend services

resource "aws_apigatewayv2_integration" "this" {
  # Basic integration configuration
  api_id             = var.api_id
  integration_type   = var.integration_type
  integration_uri    = var.integration_uri
  integration_method = var.integration_method

  # Payload format for HTTP APIs
  payload_format_version = "2.0"
}
