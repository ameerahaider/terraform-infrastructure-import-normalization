############################################
# Project Configuration
############################################
project_name       = "enterprise-stack"
environment        = "prod"
region             = "us-west-2"
availability_zones = ["us-west-2a", "us-west-2b"]
vpc_id             = "vpc-0a1b2c3d4e5f6g7h8"
private_subnets_id = ["subnet-0a1b2", "subnet-0c3d4"]
ami_subnet_id      = "subnet-0e5f6"

############################################
# Security Groups (Imported & Normalized)
############################################
security_groups = {
  ssm_egress = {
    name        = "ssm-egress-access"
    description = "Allows connectivity for AWS Systems Manager"
    ingress_rules = []
    egress_rules = [
      {
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
      }
    ]
  }
  allow_management = {
    name        = "internal-management-access"
    description = "Allows SSH access from management jump hosts"
    ingress_rules = [
      {
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_blocks = ["10.0.0.0/8"]
      }
    ]
    egress_rules = [
      {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
      }
    ]
  }
  alb_sg = {
    name        = "internal-alb-ingress"
    description = "Allows HTTPS traffic to the internal load balancer"
    ingress_rules = [
      {
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        cidr_blocks = ["10.0.0.0/8"]
      }
    ]
    egress_rules = [
      {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
      }
    ]
  }
}

############################################
# S3 Buckets (Imported & Normalized)
############################################
s3_buckets = {
  ssm_diagnosis = {
    bucket_name       = "enterprise-ssm-diagnosis-storage"
    force_destroy     = false
    versioning        = true
    enable_encryption = true
    sse_algorithm     = "AES256"
    logging_enabled   = false
    bucket_policy     = "ssm_diagnosis_policy"
    custom_tags = {
      Compliance = "Internal"
    }
  }
}

############################################
# EC2 Instances (Imported & Normalized)
############################################
ec2_instances = {
  ami_template = {
    instance_name               = "management-ami-builder"
    ami_id                      = "ami-0badd75b467ed5c73"
    instance_type               = "t4g.small"
    key_name                    = "deployment-key"
    associate_public_ip         = false
    user_data_replace_on_change = false
    custom_tags = {
      Role = "Tooling"
    }
  }
}

############################################
# IAM Roles (Imported & Normalized)
############################################
iam_roles = {
  ami_template_role = {
    role_name             = "enterprise-ami-builder-role"
    description           = "IAM role for management server with SSM permissions"
    role_path             = "/"
    assume_role_policy    = "ec2.tftpl"
    instance_profile_name = "enterprise-ami-builder-profile"
    custom_policies = [
      {
        name   = "enterprise-logging-policy"
        policy = "logs.tftpl"
      },
      {
        name   = "enterprise-s3-access-policy"
        policy = "s3.tftpl"
      }
    ]
    aws_managed_policies = [
      "arn:aws:iam::aws:policy/service-role/AmazonEC2RoleforSSM"
    ]
  }
}

############################################
# Common Tags
############################################
tags = {
  ManagedBy   = "Terraform"
  Project     = "InfrastructureNormalization"
  Department  = "CloudOperations"
}
