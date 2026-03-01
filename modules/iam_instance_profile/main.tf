# ==============================================================================
# IAM Instance Profile Resource
# ==============================================================================
# Creates an IAM instance profile to attach roles to EC2 instances

resource "aws_iam_instance_profile" "this" {
  # Basic instance profile configuration
  name = var.name
  role = var.role
}
