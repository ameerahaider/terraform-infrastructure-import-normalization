# ==============================================================================
# Network Load Balancer Resource
# ==============================================================================
# Creates a Network Load Balancer for TCP/UDP traffic distribution

resource "aws_lb" "this" {
  # Basic NLB configuration
  name               = var.name
  load_balancer_type = "network"
  subnets            = var.subnets
  internal           = var.internal

  # Protection settings
  enable_deletion_protection = var.enable_deletion_protection

  # Access logging configuration
  access_logs {
    bucket  = var.access_logs_bucket
    enabled = true
    prefix  = var.access_logs_prefix
  }

  # Resource tagging
  tags = var.tags
}
