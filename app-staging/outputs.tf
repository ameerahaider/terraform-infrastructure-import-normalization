# ==============================================================================
# Infrastructure Normalization Outputs
# ==============================================================================
# Outputs for the imported and normalized environment infrastructure

# ------------------------------------------------------------------------------
# Networking Information
# ------------------------------------------------------------------------------
output "vpc_id" {
  description = "The ID of the VPC where infrastructure was imported"
  value       = var.vpc_id
}

output "security_group_ids" {
  description = "Primary security group IDs after normalization"
  value = {
    ssm_egress      = module.ssm_egress_sg.id
    alb_internal    = module.alb_sg.id
  }
}

# ------------------------------------------------------------------------------
# Compute Information
# ------------------------------------------------------------------------------
output "ami_template_server_id" {
  description = "ID of the imported AMI template server"
  value       = module.ami_template_server.id
}

# ------------------------------------------------------------------------------
# Storage Information
# ------------------------------------------------------------------------------
output "assets_bucket_arn" {
  description = "ARN of the imported application assets bucket"
  value       = module.ssm_diagnosis_stage_bucket.arn
}