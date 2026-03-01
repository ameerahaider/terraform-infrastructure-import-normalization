# ==============================================================================
# API Gateway v2 API Resource
# ==============================================================================
# Creates an API Gateway v2 API for HTTP or WebSocket protocols

resource "aws_apigatewayv2_api" "this" {
  # Basic API configuration
  name          = var.name
  protocol_type = var.protocol_type
  description   = var.description

  # Endpoint configuration
  disable_execute_api_endpoint = var.disable_execute_api_endpoint
}
