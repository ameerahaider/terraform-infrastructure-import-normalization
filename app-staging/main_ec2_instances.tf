# ==============================================================================
# AMI Template Server
# ==============================================================================
# EC2 instance for creating custom AMI images
module "ami_template_server" {
  source                      = "../modules/ec2_instance"
  instance_name               = var.ec2_instances.ami_template.instance_name
  ami_id                      = var.ec2_instances.ami_template.ami_id
  instance_type               = var.ec2_instances.ami_template.instance_type
  subnet_id                   = var.ami_subnet_id
  security_group_ids          = [module.ssm_egress_sg.id, module.allow_management_egress_sg.id]
  key_name                    = var.ec2_instances.ami_template.key_name
  associate_public_ip         = var.ec2_instances.ami_template.associate_public_ip
  user_data_replace_on_change = var.ec2_instances.ami_template.user_data_replace_on_change
  iam_instance_profile        = module.ami_template_role_wrapper.profile_name
  tags = merge(
    var.tags,
    var.ec2_instances.ami_template.custom_tags
  )
}