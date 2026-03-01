# ==============================================================================
# ALB Listener Resource
# ==============================================================================
# Creates a listener for the Application Load Balancer to handle incoming requests

resource "aws_lb_listener" "this" {
  # Basic listener configuration
  load_balancer_arn = var.load_balancer_arn
  port              = var.port
  protocol          = var.protocol

  # SSL/TLS configuration (for HTTPS listeners)
  ssl_policy      = var.ssl_policy
  certificate_arn = var.certificate_arn

  # Default action configuration
  default_action {
    type             = var.default_action.type
    target_group_arn = var.default_action.target_group_arn

    # Forward action configuration (only for forward type)
    dynamic "forward" {
      for_each = var.default_action.type == "forward" ? [1] : []
      content {
        target_group {
          arn    = var.default_action.target_group_arn
          weight = var.default_action.target_group_weight
        }

        # Session stickiness configuration
        dynamic "stickiness" {
          for_each = lookup(var.default_action, "enable_stickiness", false) ? [1] : []
          content {
            enabled  = true
            duration = coalesce(lookup(var.default_action, "stickiness_duration", null), 0)
          }
        }
      }
    }

    # Redirect action configuration (only for redirect type)
    dynamic "redirect" {
      for_each = var.default_action.type == "redirect" ? [1] : []
      content {
        path        = lookup(var.default_action, "path", null)
        query       = lookup(var.default_action, "query", null)
        port        = lookup(var.default_action, "port", null)
        protocol    = lookup(var.default_action, "protocol", null)
        status_code = lookup(var.default_action, "status_code", null)
      }
    }
  }

  # Resource tagging
  tags = var.tags
}
