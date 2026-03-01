# ==============================================================================
# Route53 Records Module Variables
# ==============================================================================
# This module creates DNS records in a Route53 hosted zone

# ------------------------------------------------------------------------------
# Zone Configuration
# ------------------------------------------------------------------------------
variable "zone_id" {
  description = "The ID of the hosted zone where records will be created"
  type        = string
}

# ------------------------------------------------------------------------------
# DNS Records Configuration
# ------------------------------------------------------------------------------
variable "records" {
  description = <<EOT
List of DNS records (exclude NS/SOA since they are default).
Each object supports:
- name (string)
- type (string)
- ttl (optional, number)
- records (optional, list(string)) for non-alias
- alias_name (optional, string) for alias records
- alias_zone_id (optional, string) for alias records
- evaluate_target_health (optional, bool)
EOT
  type = list(object({
    name                   = string
    type                   = string
    ttl                    = optional(number)
    records                = optional(list(string))
    alias_name             = optional(string)
    alias_zone_id          = optional(string)
    evaluate_target_health = optional(bool)
  }))
  default = []
}
