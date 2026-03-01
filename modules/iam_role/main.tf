# ==============================================================================
# IAM Role Resource
# ==============================================================================
# Creates an IAM role with specified assume role policy

resource "aws_iam_role" "role" {
  # Basic role configuration
  name        = var.role_name
  path        = var.role_path
  description = var.description
  
  # Trust policy configuration
  assume_role_policy = var.assume_role_policy
  
  # Resource tagging
  tags = var.tags
}
