# ==============================================================================
# Launch Template Resource
# ==============================================================================
# Creates an EC2 launch template for use with Auto Scaling Groups

resource "aws_launch_template" "this" {
  # Basic template configuration
  name        = var.launch_template_name
  name_prefix = var.name_prefix
  description = var.description

  # Instance configuration
  image_id      = var.ami_id
  instance_type = var.instance_type
  key_name      = var.key_name

  # Network configuration
  vpc_security_group_ids = var.security_group_ids

  # IAM instance profile configuration (optional)
  dynamic "iam_instance_profile" {
    for_each = var.iam_instance_profile != null ? [1] : []
    content {
      arn  = can(regex("^arn:aws:iam::[0-9]{12}:instance-profile/", var.iam_instance_profile)) ? var.iam_instance_profile : null
      name = !can(regex("^arn:aws:iam::[0-9]{12}:instance-profile/", var.iam_instance_profile)) ? var.iam_instance_profile : null
    }
  }

  # User data script
  user_data = var.user_data

  # Root volume configuration (optional)
  dynamic "block_device_mappings" {
    for_each = var.root_device_name == null ? [] : [1]
    content {
      device_name = var.root_device_name

      ebs {
        volume_size           = var.root_volume_size
        volume_type           = var.root_volume_type
        delete_on_termination = var.delete_on_termination
        encrypted             = var.volume_encrypted
      }
    }
  }

  # Additional EBS volumes (optional)
  dynamic "block_device_mappings" {
    for_each = var.extra_volumes
    content {
      device_name = block_device_mappings.value.device_name
      ebs {
        volume_size           = block_device_mappings.value.volume_size
        volume_type           = block_device_mappings.value.volume_type
        delete_on_termination = block_device_mappings.value.delete_on_termination
        encrypted             = block_device_mappings.value.encrypted
      }
    }
  }

  # Resource tagging
  tags = var.tags
}
