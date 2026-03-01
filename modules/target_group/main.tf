# ==============================================================================
# Load Balancer Target Group Resource
# ==============================================================================
# Creates a target group for load balancer traffic distribution

resource "aws_lb_target_group" "this" {
  # Basic target group configuration
  name        = var.name
  port        = var.port
  protocol    = var.protocol
  target_type = var.target_type
  vpc_id      = var.vpc_id

  # Health check configuration
  health_check {
    enabled             = var.health_check_enabled
    interval            = var.health_check_interval
    path                = var.health_check_path
    port                = var.health_check_port
    protocol            = var.health_check_protocol
    timeout             = var.health_check_timeout
    healthy_threshold   = var.healthy_threshold
    unhealthy_threshold = var.unhealthy_threshold
    matcher             = var.health_check_matcher
  }

  # Deregistration delay configuration
  deregistration_delay = var.deregistration_delay

  # Session stickiness configuration
  stickiness {
    enabled         = var.stickiness_enabled
    type            = var.stickiness_type
    cookie_duration = var.stickiness_cookie_duration
  }

  # Resource tagging
  tags = var.tags
}
