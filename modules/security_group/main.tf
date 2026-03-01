# ==============================================================================
# Security Group Resource
# ==============================================================================
# Creates a security group with configurable ingress and egress rules

resource "aws_security_group" "sg" {
  # Basic security group configuration
  name        = var.name
  description = var.description
  vpc_id      = var.vpc_id

  # Dynamic ingress rules configuration
  dynamic "ingress" {
    for_each = var.ingress_rules
    content {
      from_port   = ingress.value.from_port
      to_port     = ingress.value.to_port
      protocol    = ingress.value.protocol
      description = lookup(ingress.value, "description", null)
      self        = lookup(ingress.value, "self", null)

      # Source configuration (CIDR blocks or security groups)
      cidr_blocks     = lookup(ingress.value, "cidr_blocks", null)
      security_groups = lookup(ingress.value, "security_groups", null)
    }
  }

  # Dynamic egress rules configuration
  dynamic "egress" {
    for_each = var.egress_rules
    content {
      from_port   = egress.value.from_port
      to_port     = egress.value.to_port
      protocol    = egress.value.protocol
      description = lookup(egress.value, "description", null)
      self        = lookup(egress.value, "self", null)

      # Destination configuration (CIDR blocks or security groups)
      cidr_blocks     = lookup(egress.value, "cidr_blocks", null)
      security_groups = lookup(egress.value, "security_groups", null)
    }
  }

  # Resource tagging
  tags = var.tags
}
