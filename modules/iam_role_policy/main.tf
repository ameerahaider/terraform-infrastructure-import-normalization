resource "aws_iam_role_policy" "inline" {
  name   = var.name
  role   = var.role_id
  policy = var.policy
}
