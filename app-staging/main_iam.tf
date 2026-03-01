# ==============================================================================
# Management Server IAM Resources
# ==============================================================================
# IAM role for management server with EC2 and SSM permissions
module "ami_template_role" {
  source             = "../modules/iam_role"
  role_name          = var.iam_roles.ami_template_role.role_name
  assume_role_policy = templatefile("${path.module}/templates/assume_role/${var.iam_roles.ami_template_role.assume_role_policy}", {})
  tags               = var.tags
}

# Attach AWS managed SSM policy
module "ami_template_role_policy_attachment" {
  source     = "../modules/iam_role_policy_attachment"
  role_name  = module.ami_template_role.role_name
  policy_arn = var.iam_roles.ami_template_role.aws_managed_policies[0]
}

# Custom CloudWatch Logs policy
module "ami_template_role_policy1" {
  source = "../modules/iam_managed_policy"
  name   = var.iam_roles.ami_template_role.custom_policies[0].name
  policy = templatefile("${path.module}/templates/iam_policy/${var.iam_roles.ami_template_role.custom_policies[0].policy}", {})
  tags   = var.tags
}

module "ami_template_role_policy1_attach" {
  source     = "../modules/iam_role_policy_attachment"
  role_name  = module.ami_template_role.role_name
  policy_arn = module.ami_template_role_policy1.arn
}

# Custom S3 access policy
module "ami_template_role_policy2" {
  source = "../modules/iam_managed_policy"
  name   = var.iam_roles.ami_template_role.custom_policies[1].name
  policy = templatefile("${path.module}/templates/iam_policy/${var.iam_roles.ami_template_role.custom_policies[1].policy}", {})
  tags   = var.tags
}

module "ami_template_role_policy2_attach" {
  source     = "../modules/iam_role_policy_attachment"
  role_name  = module.ami_template_role.role_name
  policy_arn = module.ami_template_role_policy2.arn
}

# Instance profile for EC2 attachment
module "ami_template_role_wrapper" {
  source = "../modules/iam_instance_profile"
  name   = var.iam_roles.ami_template_role.instance_profile_name
  role   = module.ami_template_role.role_name
}
