# ==============================================================================
# API Gateway v2 Route Resource
# ==============================================================================
# Creates a route to define request routing for API Gateway v2

resource "aws_apigatewayv2_route" "this" {
  # Basic route configuration
  api_id    = var.api_id
  route_key = var.route_key

  # Target integration for the route
  target = "integrations/${var.target_integration_id}"
}
