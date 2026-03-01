# ==============================================================================
# Infrastructure Import & Normalization
# ==============================================================================
# This file demonstrates the use of Terraform 'import' blocks to bring existing 
# legacy infrastructure under management. This approach allowed for a non-destructive
# transition of manually provisioned resources into the modular infrastructure-as-code
# pattern used throughout this project.

# Note: The IDs used below are examples and would correspond to real resource IDs 
# in the AWS environment during the migration phase.

# 1. Importing Foundational Security Groups
# Security groups are often imported first to establish the connectivity rules 
# before attaching them to compute resources.
import {
  to = module.ssm_egress_sg.aws_security_group.sg
  id = "sg-0987654321fedcba0" # Example ID for existing SSM SG
}

import {
  to = module.alb_sg.aws_security_group.sg
  id = "sg-0123456789abcdef0" # Example ID for existing ALB SG
}

# 2. Importing Compute Infrastructure
# Transitioning manually launched EC2 instances into a managed state.
import {
  to = module.ami_template_server.aws_instance.this
  id = "i-0a1b2c3d4e5f6g7h8" # Example ID for the AMI template server
}

# 3. Importing IAM Roles & Profiles
# Consolidating existing IAM roles into the new normalized naming convention.
import {
  to = module.ami_template_role_wrapper.aws_iam_role.role
  id = "enterprise-prod-ami-template-role"
}

# 4. Importing Storage (S3 Buckets)
# Bringing existing data storage buckets into the centralized Terraform management.
import {
  to = module.ssm_diagnosis_stage_bucket.aws_s3_bucket.this
  id = "enterprise-ssm-diagnosis-storage"
}
