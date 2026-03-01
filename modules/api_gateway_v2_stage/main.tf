# ==============================================================================
# API Gateway v2 Stage Resource
# ==============================================================================
# Creates a deployment stage for API Gateway v2

resource "aws_apigatewayv2_stage" "this" {
  # Basic stage configuration
  api_id = var.api_id
  name   = var.name

  # Auto-deployment configuration
  auto_deploy = var.auto_deploy
}
