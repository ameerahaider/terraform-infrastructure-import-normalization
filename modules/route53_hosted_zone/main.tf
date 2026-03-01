# ==============================================================================
# Route53 Hosted Zone Resource
# ==============================================================================
# Creates a Route53 hosted zone for DNS management

resource "aws_route53_zone" "this" {
  # Basic hosted zone configuration
  name          = var.domain_name
  comment       = var.comment
  force_destroy = var.force_destroy
  
  # Resource tagging
  tags = var.tags
}
