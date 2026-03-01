# ==============================================================================
# API Gateway v2 Domain Name Resource
# ==============================================================================
# Creates a custom domain name for API Gateway v2

resource "aws_apigatewayv2_domain_name" "this" {
  # Domain name configuration
  domain_name = var.domain_name

  # Domain name configuration block
  domain_name_configuration {
    certificate_arn = var.certificate_arn # ACM certificate for SSL/TLS
    endpoint_type   = "REGIONAL"          # Regional endpoint type
    security_policy = "TLS_1_2"           # TLS security policy
  }
}
