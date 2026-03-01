# ==============================================================================
# Route53 Records Resource
# ==============================================================================
# Creates DNS records in a Route53 hosted zone

resource "aws_route53_record" "this" {
  for_each = { for r in var.records : "${r.name}_${r.type}" => r }

  # Basic record configuration
  zone_id = var.zone_id
  name    = each.value.name
  type    = each.value.type

  # TTL configuration (only for non-alias records)
  ttl = contains(["A", "AAAA", "CNAME", "TXT", "MX", "SRV"], each.value.type) && lookup(each.value, "alias_name", null) == null ? lookup(each.value, "ttl", 300) : null

  # Standard DNS records
  records = lookup(each.value, "records", null)

  # Alias records configuration (for A/AAAA records pointing to AWS resources)
  dynamic "alias" {
    for_each = lookup(each.value, "alias_name", null) != null ? [1] : []
    content {
      name                   = each.value.alias_name
      zone_id                = each.value.alias_zone_id
      evaluate_target_health = lookup(each.value, "evaluate_target_health", false)
    }
  }
}
