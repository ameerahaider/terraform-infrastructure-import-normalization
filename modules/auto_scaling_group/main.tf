# ==============================================================================
# Auto Scaling Group Resource
# ==============================================================================
# Creates an Auto Scaling Group for managing EC2 instances

resource "aws_autoscaling_group" "this" {
  # Basic ASG configuration
  name                = var.asg_name
  desired_capacity    = var.desired_capacity
  min_size            = var.min_size
  max_size            = var.max_size
  vpc_zone_identifier = var.subnet_ids

  # Health check configuration
  health_check_type         = var.health_check_type
  health_check_grace_period = var.health_check_grace_period

  # Launch template configuration
  launch_template {
    id      = var.launch_template_id
    version = var.launch_template_version
  }

  # Load balancer integration
  target_group_arns = var.target_group_arns

  # Dynamic tagging with propagation to instances
  dynamic "tag" {
    for_each = var.tags
    content {
      key                 = tag.key
      value               = tag.value
      propagate_at_launch = true
    }
  }

  # Lifecycle management
  lifecycle {
    ignore_changes = [
      force_delete,
      force_delete_warm_pool,
      ignore_failed_scaling_activities,
      wait_for_capacity_timeout,
    ]
  }
}
