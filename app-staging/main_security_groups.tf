# ==============================================================================
# Security Groups: Infrastructure Normalization
# ==============================================================================

# Security group for Session Manager connectivity
module "ssm_egress_sg" {
  source        = "../modules/security_group"
  name          = "${var.project_name}-${var.environment}-${var.security_groups.ssm_egress.name}"
  description   = var.security_groups.ssm_egress.description
  vpc_id        = var.vpc_id
  ingress_rules = var.security_groups.ssm_egress.ingress_rules
  egress_rules  = var.security_groups.ssm_egress.egress_rules
  tags          = merge(var.tags, var.security_groups.ssm_egress.custom_tags)
}

# Security group for SSH management access from jump hosts
module "allow_management_egress_sg" {
  source        = "../modules/security_group"
  name          = "${var.project_name}-${var.environment}-${var.security_groups.allow_management.name}"
  description   = var.security_groups.allow_management.description
  vpc_id        = var.vpc_id
  ingress_rules = var.security_groups.allow_management.ingress_rules
  egress_rules  = var.security_groups.allow_management.egress_rules
  tags          = merge(var.tags, var.security_groups.allow_management.custom_tags)
}

# Security group for Load Balancer ingress
module "alb_sg" {
  source        = "../modules/security_group"
  name          = var.security_groups.alb_sg.name
  description   = var.security_groups.alb_sg.description
  vpc_id        = var.vpc_id
  ingress_rules = var.security_groups.alb_sg.ingress_rules
  egress_rules  = var.security_groups.alb_sg.egress_rules
  tags          = merge(var.tags, var.security_groups.alb_sg.custom_tags)
}