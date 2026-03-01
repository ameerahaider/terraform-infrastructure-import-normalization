# ==============================================================================
# ALB Listener Rule Resource
# ==============================================================================
# Creates listener rules for advanced traffic routing based on conditions

resource "aws_lb_listener_rule" "this" {
  # Basic rule configuration
  listener_arn = var.listener_arn
  priority     = var.priority

  # Dynamic action configuration
  dynamic "action" {
    for_each = var.actions
    content {
      type             = action.value.type
      order            = lookup(action.value, "order", null)
      target_group_arn = lookup(action.value, "target_group_arn", null)

      # Redirect action configuration
      dynamic "redirect" {
        for_each = action.value.redirect != null ? [action.value.redirect] : []
        content {
          host        = lookup(redirect.value, "host", null)
          path        = lookup(redirect.value, "path", null)
          port        = lookup(redirect.value, "port", null)
          protocol    = lookup(redirect.value, "protocol", null)
          query       = lookup(redirect.value, "query", null)
          status_code = redirect.value.status_code
        }
      }

      # Fixed response action configuration
      dynamic "fixed_response" {
        for_each = action.value.fixed_response != null ? [action.value.fixed_response] : []
        content {
          content_type = fixed_response.value.content_type
          message_body = lookup(fixed_response.value, "message_body", null)
          status_code  = lookup(fixed_response.value, "status_code", null)
        }
      }
    }
  }

  # Dynamic condition configuration
  dynamic "condition" {
    for_each = var.conditions
    content {
      # Host header condition
      dynamic "host_header" {
        for_each = condition.value.host_header != null ? [condition.value.host_header] : []
        content { values = host_header.value.values }
      }

      # Path pattern condition
      dynamic "path_pattern" {
        for_each = condition.value.path_pattern != null ? [condition.value.path_pattern] : []
        content { values = path_pattern.value.values }
      }

      # HTTP header condition
      dynamic "http_header" {
        for_each = condition.value.http_header != null ? [condition.value.http_header] : []
        content {
          http_header_name = http_header.value.http_header_name
          values           = http_header.value.values
        }
      }

      # HTTP request method condition
      dynamic "http_request_method" {
        for_each = condition.value.http_request_method != null ? [condition.value.http_request_method] : []
        content { values = http_request_method.value.values }
      }
    }
  }

  # Resource tagging
  tags = var.tags
}
