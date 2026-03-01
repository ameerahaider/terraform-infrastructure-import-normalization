# Terraform Infrastructure Runbook

## Overview

This runbook provides step-by-step instructions for adding, updating, and managing AWS resources across all staging environments using Terraform.

## Environment Structure

Each environment is defined in its respective folder:

- `app-staging/`

## File Structure

Each environment contains the following files:

### Core Configuration Files

- **`data.tf`** - Retrieves AWS account ID, user ID, ARN, and current region
- **`outputs.tf`** - Defines required outputs
- **`providers.tf`** - AWS provider configuration with region and profile settings
- **`versions.tf`** - Terraform version requirements and S3 backend configuration
- **`variables.tf`** - Variable definitions
- **`terraform.tfvars`** - Variable values and configurations

### Resource-Specific Files

- **`main_acm.tf`** - SSL/TLS Certificates
- **`main_auto_scaling_groups.tf`** - Auto Scaling Groups
- **`main_ec2_instances.tf`** - EC2 Instances
- **`main_iam.tf`** - IAM Roles, Policies, and Instance Profiles
- **`main_lambda_functions.tf`** - Lambda Functions
- **`main_launch_templates.tf`** - Launch Templates
- **`main_load_balancers.tf`** - Application and Network Load Balancers
- **`main_listeners.tf`** - Load Balancer Listeners and Rules
- **`main_route_53.tf`** - Route53 Hosted Zones and DNS Records
- **`main_security_groups.tf`** - Security Groups
- **`main_target_groups.tf`** - Target Groups
- **`main_s3_buckets.tf`** - S3 Buckets
- **`main_api_gateway.tf`** - API Gateway v2
- **`main_sns.tf`** - SNS Topics and Subscriptions
- **`main_sqs.tf`** - SQS Queues

## Resource Management Instructions

### 1. Route53 Hosted Zone

#### Add a Hosted Zone

**Step 1:** In `terraform.tfvars`, add to the `hosted_zones` variable:

```hcl
hosted_zones = {
  # ... existing zones ...

  new_zone_key = {
    domain_name   = "example.domain.com"
    comment       = "Hosted zone for example application"
    force_destroy = false
    custom_tags   = {
      Application = "ExampleApp"
    }
  }
}
```

**Step 2:** In `main_route_53.tf`, add the module:

```hcl
# Example application domain
module "example_hosted_zone" {
  source        = "../modules/route53_hosted_zone"
  domain_name   = var.hosted_zones.new_zone_key.domain_name
  comment       = var.hosted_zones.new_zone_key.comment
  force_destroy = var.hosted_zones.new_zone_key.force_destroy
  tags          = merge(var.tags, var.hosted_zones.new_zone_key.custom_tags)
}
```

### 2. Route53 DNS Records

#### Add DNS Records

**Step 1:** In `terraform.tfvars`, add to the `dns_records` variable:

```hcl
dns_records = {
  # ... existing records ...

  "new_zone_key" = [
    {
      name                   = "www"
      type                   = "A"
      alias_name             = "example-alb-123456789.us-west-2.elb.amazonaws.com"
      alias_zone_id          = "Z1D633PJN98FT9"
      evaluate_target_health = true
    },
    {
      name    = "api"
      type    = "CNAME"
      ttl     = 300
      records = ["api.example.com"]
    }
  ]
}
```

**Step 2:** In `main_route_53.tf`, add the module:

```hcl
# DNS records for example domain
module "example_dns_records" {
  source          = "../modules/route53_records"
  hosted_zone_id  = module.example_hosted_zone.zone_id
  dns_records     = var.dns_records.new_zone_key
}
```

### 3. Security Groups

#### Add a Security Group

**Step 1:** In `terraform.tfvars`, add to the `security_groups` variable:

```hcl
security_groups = {
  # ... existing security groups ...

  example_sg = {
    name        = "example-security-group"
    description = "Security group for example application"
    ingress_rules = [
      {
        from_port   = 80
        to_port     = 80
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "HTTP access"
      },
      {
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "HTTPS access"
      }
    ]
    egress_rules = [
      {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
        description = "All outbound traffic"
      }
    ]
    custom_tags = {
      Application = "ExampleApp"
    }
  }
}
```

**Step 2:** In `main_security_groups.tf`, add the module:

```hcl
# Example application security group
module "example_security_group" {
  source        = "../modules/security_group"
  vpc_id        = var.vpc_id
  name          = var.security_groups.example_sg.name
  description   = var.security_groups.example_sg.description
  ingress_rules = var.security_groups.example_sg.ingress_rules
  egress_rules  = var.security_groups.example_sg.egress_rules
  tags          = merge(var.tags, var.security_groups.example_sg.custom_tags)
}
```

### 4. Launch Templates

#### Add a Launch Template

**Step 1:** In `terraform.tfvars`, add to the `launch_templates` variable:

```hcl
launch_templates = {
  # ... existing templates ...

  example_template = {
    launch_template_name  = "example-launch-template"
    ami_id                = "ami-0123456789abcdef0"
    instance_type         = "t3.medium"
    key_name              = "example-key-pair"
    root_device_name      = "/dev/xvda"
    root_volume_size      = 20
    root_volume_type      = "gp3"
    delete_on_termination = true
    volume_encrypted      = true
    extra_volumes = [
      {
        device_name           = "/dev/xvdf"
        volume_size           = 100
        volume_type           = "gp3"
        delete_on_termination = true
        encrypted             = true
      }
    ]
    custom_tags = {
      Application = "ExampleApp"
    }
  }
}
```

**Step 2:** In `main_launch_templates.tf`, add the module:

```hcl
# Example application launch template
module "example_launch_template" {
  source                = "../modules/launch_template"
  launch_template_name  = var.launch_templates.example_template.launch_template_name
  ami_id                = var.launch_templates.example_template.ami_id
  instance_type         = var.launch_templates.example_template.instance_type
  key_name              = var.launch_templates.example_template.key_name
  security_group_ids    = [module.example_security_group.security_group_id]
  root_device_name      = var.launch_templates.example_template.root_device_name
  root_volume_size      = var.launch_templates.example_template.root_volume_size
  root_volume_type      = var.launch_templates.example_template.root_volume_type
  delete_on_termination = var.launch_templates.example_template.delete_on_termination
  volume_encrypted      = var.launch_templates.example_template.volume_encrypted
  extra_volumes         = var.launch_templates.example_template.extra_volumes
  tags                  = merge(var.tags, var.launch_templates.example_template.custom_tags)
}
```

### 5. Auto Scaling Groups

#### Add an Auto Scaling Group

**Step 1:** In `terraform.tfvars`, add to the `auto_scaling_groups` variable:

```hcl
auto_scaling_groups = {
  # ... existing ASGs ...

  example_asg = {
    asg_name                  = "example-auto-scaling-group"
    desired_capacity          = 2
    min_size                  = 1
    max_size                  = 5
    health_check_type         = "ELB"
    launch_template_key       = "example_template"
    launch_template_version   = "$Latest"
    health_check_grace_period = 300
    custom_tags = {
      Application = "ExampleApp"
    }
  }
}
```

**Step 2:** In `main_auto_scaling_groups.tf`, add the module:

```hcl
# Example application auto scaling group
module "example_auto_scaling_group" {
  source                    = "../modules/auto_scaling_group"
  asg_name                  = var.auto_scaling_groups.example_asg.asg_name
  desired_capacity          = var.auto_scaling_groups.example_asg.desired_capacity
  min_size                  = var.auto_scaling_groups.example_asg.min_size
  max_size                  = var.auto_scaling_groups.example_asg.max_size
  health_check_type         = var.auto_scaling_groups.example_asg.health_check_type
  launch_template_id        = module.example_launch_template.launch_template_id
  launch_template_version   = var.auto_scaling_groups.example_asg.launch_template_version
  vpc_zone_identifier       = var.private_subnets_id
  health_check_grace_period = var.auto_scaling_groups.example_asg.health_check_grace_period
  tags                      = merge(var.tags, var.auto_scaling_groups.example_asg.custom_tags)
}
```

### 6. Load Balancers (ALB/NLB)

#### Add an Application Load Balancer

**Step 1:** In `terraform.tfvars`, add to the `load_balancers` variable:

```hcl
load_balancers = {
  # ... existing load balancers ...

  example_alb = {
    name                       = "example-application-load-balancer"
    internal                   = false
    enable_deletion_protection = false
    access_logs_bucket         = "example-alb-access-logs"
    access_logs_prefix         = "example-alb"
    custom_tags = {
      Application = "ExampleApp"
    }
  }
}
```

**Step 2:** In `main_load_balancers.tf`, add the module:

```hcl
# Example application load balancer
module "example_alb" {
  source                     = "../modules/alb"
  name                       = var.load_balancers.example_alb.name
  internal                   = var.load_balancers.example_alb.internal
  security_groups            = [module.example_security_group.security_group_id]
  subnets                    = var.public_subnets_id
  enable_deletion_protection = var.load_balancers.example_alb.enable_deletion_protection
  access_logs_bucket         = var.load_balancers.example_alb.access_logs_bucket
  access_logs_prefix         = var.load_balancers.example_alb.access_logs_prefix
  tags                       = merge(var.tags, var.load_balancers.example_alb.custom_tags)
}
```

### 7. Target Groups

#### Add a Target Group

**Step 1:** In `terraform.tfvars`, add to the `target_groups` variable:

```hcl
target_groups = {
  # ... existing target groups ...

  example_tg = {
    name                  = "example-target-group"
    port                  = 80
    protocol              = "HTTP"
    target_type           = "instance"
    health_check_path     = "/health"
    healthy_threshold     = 2
    unhealthy_threshold   = 2
    health_check_interval = 30
    health_check_matcher  = "200"
    health_check_port     = "traffic-port"
    stickiness_enabled    = false
    custom_tags = {
      Application = "ExampleApp"
    }
  }
}
```

**Step 2:** In `main_target_groups.tf`, add the module:

```hcl
# Example application target group
module "example_target_group" {
  source                = "../modules/target_group"
  name                  = var.target_groups.example_tg.name
  port                  = var.target_groups.example_tg.port
  protocol              = var.target_groups.example_tg.protocol
  vpc_id                = var.vpc_id
  target_type           = var.target_groups.example_tg.target_type
  health_check_path     = var.target_groups.example_tg.health_check_path
  healthy_threshold     = var.target_groups.example_tg.healthy_threshold
  unhealthy_threshold   = var.target_groups.example_tg.unhealthy_threshold
  health_check_interval = var.target_groups.example_tg.health_check_interval
  health_check_matcher  = var.target_groups.example_tg.health_check_matcher
  health_check_port     = var.target_groups.example_tg.health_check_port
  stickiness_enabled    = var.target_groups.example_tg.stickiness_enabled
  tags                  = merge(var.tags, var.target_groups.example_tg.custom_tags)
}
```

### 8. ACM Certificates

#### Add an SSL Certificate

**Step 1:** In `terraform.tfvars`, add to the `acm_certificates` variable:

```hcl
acm_certificates = {
  # ... existing certificates ...

  example_cert = {
    domain_name       = "example.domain.com"
    validation_method = "DNS"
    key_algorithm     = "RSA_2048"
    custom_tags = {
      Application = "ExampleApp"
    }
  }
}
```

**Step 2:** In `main_acm.tf`, add the module:

```hcl
# Example application SSL certificate
module "example_certificate" {
  source            = "../modules/acm_certificate"
  domain_name       = var.acm_certificates.example_cert.domain_name
  validation_method = var.acm_certificates.example_cert.validation_method
  key_algorithm     = var.acm_certificates.example_cert.key_algorithm
  tags              = merge(var.tags, var.acm_certificates.example_cert.custom_tags)
}
```

### 9. EC2 Instances

#### Add an EC2 Instance

**Step 1:** In `terraform.tfvars`, add to the `ec2_instances` variable:

```hcl
ec2_instances = {
  # ... existing instances ...

  example_instance = {
    instance_name               = "example-ec2-instance"
    ami_id                      = "ami-0123456789abcdef0"
    instance_type               = "t3.medium"
    key_name                    = "example-key-pair"
    associate_public_ip         = false
    user_data_replace_on_change = false
    root_volume_size            = 20
    custom_tags = {
      Application = "ExampleApp"
    }
  }
}
```

**Step 2:** In `main_ec2_instances.tf`, add the module:

```hcl
# Example EC2 instance
module "example_ec2_instance" {
  source                      = "../modules/ec2_instance"
  instance_name               = var.ec2_instances.example_instance.instance_name
  ami_id                      = var.ec2_instances.example_instance.ami_id
  instance_type               = var.ec2_instances.example_instance.instance_type
  key_name                    = var.ec2_instances.example_instance.key_name
  subnet_id                   = var.private_subnets_id[0]
  security_group_ids          = [module.example_security_group.security_group_id]
  associate_public_ip_address = var.ec2_instances.example_instance.associate_public_ip
  user_data_replace_on_change = var.ec2_instances.example_instance.user_data_replace_on_change
  root_volume_size            = var.ec2_instances.example_instance.root_volume_size
  tags                        = merge(var.tags, var.ec2_instances.example_instance.custom_tags)
}
```

### 10. S3 Buckets

#### Add an S3 Bucket

**Step 1:** In `terraform.tfvars`, add to the `s3_buckets` variable:

```hcl
s3_buckets = {
  # ... existing buckets ...

  example_bucket = {
    bucket_name           = "example-application-bucket"
    force_destroy         = false
    versioning            = true
    enable_encryption     = true
    sse_algorithm         = "AES256"
    logging_enabled       = true
    logging_target_bucket = "example-logging-bucket"
    logging_target_prefix = "access-logs/"
    custom_tags = {
      Application = "ExampleApp"
    }
  }
}
```

**Step 2:** In `main_s3_buckets.tf`, add the module:

```hcl
# Example S3 bucket
module "example_s3_bucket" {
  source                = "../modules/s3_bucket"
  bucket_name           = var.s3_buckets.example_bucket.bucket_name
  force_destroy         = var.s3_buckets.example_bucket.force_destroy
  versioning            = var.s3_buckets.example_bucket.versioning
  enable_encryption     = var.s3_buckets.example_bucket.enable_encryption
  sse_algorithm         = var.s3_buckets.example_bucket.sse_algorithm
  logging_enabled       = var.s3_buckets.example_bucket.logging_enabled
  logging_target_bucket = var.s3_buckets.example_bucket.logging_target_bucket
  logging_target_prefix = var.s3_buckets.example_bucket.logging_target_prefix
  bucket_policy         = var.s3_buckets.example_bucket.bucket_policy
  tags                  = merge(var.tags, var.s3_buckets.example_bucket.custom_tags)
}
```

### 11. IAM Roles

#### Add Complete IAM Roles with All Policy Types

- **Custom Managed Policies**: Reusable policies created and managed by you
- **Inline Policies**: Policies embedded directly in the role
- **AWS Managed Policies**: Pre-built policies provided by AWS
- **Policy Attachments**: Additional policy attachments for flexibility

**Step 1:** In `terraform.tfvars`, add one comprehensive IAM role with all policy types:

```hcl
iam_roles = {
  # ... existing roles ...

  # Complete example with inline policies, custom managed policies, and AWS managed policies
  example_comprehensive_role = {
    role_name             = "example-comprehensive-role"
    assume_role_policy    = "templates/assume_role/ec2.tftpl"
    instance_profile_name = "example-comprehensive-instance-profile"
    description           = "Complete IAM role with all three policy types"

    # Inline policies (embedded directly in the role)
    inline_policies = [
      {
        name   = "example-inline-dynamodb-policy"
        policy = "templates/iam_policy/dynamodb_inline.tftpl"
      }
    ]

    # Custom managed policies (created as separate IAM policies and attached)
    custom_policies = [
      {
        name   = "example-s3-access-policy"
        policy = "templates/iam_policy/s3.tftpl"
      },
      {
        name   = "example-logs-policy"
        policy = "templates/iam_policy/logs.tftpl"
      }
    ]

    # AWS managed policies (pre-built by AWS)
    aws_managed_policies = [
      "arn:aws:iam::aws:policy/CloudWatchAgentServerPolicy",
      "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore",
      "arn:aws:iam::aws:policy/AmazonEC2ReadOnlyAccess"
    ]

    custom_tags = {
      Application = "ExampleApp"
      Environment = "Staging"
    }
  }
}
```

**Step 2:** Create policy template files in the `templates/` directory:

> **Important**: All IAM policies are stored as template files in the `templates/` directory and referenced from `terraform.tfvars`. This approach provides better organization and reusability.

**Directory Structure:**

```
templates/
├── assume_role/
│   ├── ec2.tftpl
│   └── lambda.tftpl
├── iam_policy/
│   ├── logs.tftpl
│   ├── s3.tftpl
│   ├── logzio_cw_trigger.tftpl
│   ├── wkhtmltopdf_ec2.tftpl
│   └── wkhtmltopdf_lambda_basic.tftpl
└── s3_policy/
    └── ssm_diagnosis_bucket_policy.tftpl
```

**Create `templates/assume_role/ec2.tftpl`:**

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Principal": {
        "Service": "ec2.amazonaws.com"
      },
      "Action": "sts:AssumeRole"
    }
  ]
}
```

**Create `templates/assume_role/lambda.tftpl`:**

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      },
      "Action": "sts:AssumeRole"
    }
  ]
}
```

**Create `templates/iam_policy/s3.tftpl`:**

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": [
        "s3:GetObject",
        "s3:PutObject",
        "s3:DeleteObject",
        "s3:ListBucket"
      ],
      "Resource": [
        "arn:aws:s3:::example-bucket",
        "arn:aws:s3:::example-bucket/*"
      ]
    }
  ]
}
```

**Create `templates/iam_policy/logs.tftpl`:**

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Action": [
        "logs:CreateLogGroup",
        "logs:CreateLogStream",
        "logs:PutLogEvents",
        "logs:DescribeLogStreams"
      ],
      "Effect": "Allow",
      "Resource": "arn:aws:logs:*:*:*"
    }
  ]
}
```

**Step 3:** In `main_iam.tf`, add all required modules for the comprehensive role:

```hcl
# ==============================================================================
# COMPREHENSIVE ROLE WITH ALL THREE POLICY TYPES
# ==============================================================================

# Step 1: Create the IAM role
module "example_comprehensive_role" {
  source             = "../modules/iam_role"
  role_name          = var.iam_roles.example_comprehensive_role.role_name
  assume_role_policy = templatefile("${path.module}/${var.iam_roles.example_comprehensive_role.assume_role_policy}", {})
  description        = var.iam_roles.example_comprehensive_role.description
  tags               = merge(var.tags, var.iam_roles.example_comprehensive_role.custom_tags)
}

# Step 2: Attach AWS managed policies (one module per policy)
module "example_comprehensive_role_aws_policy1" {
  source     = "../modules/iam_role_policy_attachment"
  role_name  = module.example_comprehensive_role.role_name
  policy_arn = var.iam_roles.example_comprehensive_role.aws_managed_policies[0]
}

module "example_comprehensive_role_aws_policy2" {
  source     = "../modules/iam_role_policy_attachment"
  role_name  = module.example_comprehensive_role.role_name
  policy_arn = var.iam_roles.example_comprehensive_role.aws_managed_policies[1]
}

module "example_comprehensive_role_aws_policy3" {
  source     = "../modules/iam_role_policy_attachment"
  role_name  = module.example_comprehensive_role.role_name
  policy_arn = var.iam_roles.example_comprehensive_role.aws_managed_policies[2]
}

# Step 3: Create inline policies (embedded in the role)
module "example_comprehensive_role_inline_policy" {
  source  = "../modules/iam_role_policy"
  name    = var.iam_roles.example_comprehensive_role.inline_policies[0].name
  role_id = module.example_comprehensive_role.role_id
  policy  = templatefile("${path.module}/${var.iam_roles.example_comprehensive_role.inline_policies[0].policy}", {})
}

# Step 4: Create custom managed policies (reusable across roles)
module "example_s3_managed_policy" {
  source      = "../modules/iam_managed_policy"
  name        = var.iam_roles.example_comprehensive_role.custom_policies[0].name
  description = "Custom S3 access policy"
  policy      = templatefile("${path.module}/${var.iam_roles.example_comprehensive_role.custom_policies[0].policy}", {})
  tags        = var.tags
}

module "example_logs_managed_policy" {
  source      = "../modules/iam_managed_policy"
  name        = var.iam_roles.example_comprehensive_role.custom_policies[1].name
  description = "Custom CloudWatch logs policy"
  policy      = templatefile("${path.module}/${var.iam_roles.example_comprehensive_role.custom_policies[1].policy}", {})
  tags        = var.tags
}

# Step 5: Attach custom managed policies to the role
module "example_s3_policy_attachment" {
  source     = "../modules/iam_role_policy_attachment"
  role_name  = module.example_comprehensive_role.role_name
  policy_arn = module.example_s3_managed_policy.arn
}

module "example_logs_policy_attachment" {
  source     = "../modules/iam_role_policy_attachment"
  role_name  = module.example_comprehensive_role.role_name
  policy_arn = module.example_logs_managed_policy.arn
}

# Step 6: Create instance profile (for EC2 roles)
module "example_comprehensive_instance_profile" {
  source = "../modules/iam_instance_profile"
  name   = var.iam_roles.example_comprehensive_role.instance_profile_name
  role   = module.example_comprehensive_role.role_name
}
```

## Summary of Required Modules

For one complete IAM role with **all** policy types, you need:

1. **1x iam_role** - Creates the base role
2. **1x iam_role_policy_attachment** - Attaches one AWS managed policies
3. **1x iam_role_policy** - Creates inline policy
4. **1x iam_managed_policy** - Creates one custom managed policies
5. **1x iam_role_policy_attachment** - Attaches custom managed policies
6. **1x iam_instance_profile** - Creates instance profile (if needed)

### 12. Lambda Functions

#### Add a Lambda Function

**Step 1:** In `terraform.tfvars`, add to the `lambda_functions` variable:

```hcl
lambda_functions = {
  # ... existing functions ...

  example_lambda = {
    function_name     = "example-lambda-function"
    description       = "Example Lambda function"
    role_arn_key      = "example_role"
    handler           = "index.handler"
    runtime           = "python3.9"
    timeout           = 30
    memory_size       = 128
    filename          = "example-function.zip"
    architectures     = ["x86_64"]
    environment_variables = {
      ENV = "staging"
    }
    custom_tags = {
      Application = "ExampleApp"
    }
  }
}
```

**Step 2:** In `main_lambda_functions.tf`, add the module:

```hcl
# Example Lambda function
module "example_lambda_function" {
  source                = "../modules/lambda_function"
  function_name         = var.lambda_functions.example_lambda.function_name
  description           = var.lambda_functions.example_lambda.description
  role_arn              = module.example_iam_role.role_arn
  handler               = var.lambda_functions.example_lambda.handler
  runtime               = var.lambda_functions.example_lambda.runtime
  timeout               = var.lambda_functions.example_lambda.timeout
  memory_size           = var.lambda_functions.example_lambda.memory_size
  filename              = var.lambda_functions.example_lambda.filename
  architectures         = var.lambda_functions.example_lambda.architectures
  environment_variables = var.lambda_functions.example_lambda.environment_variables
  tags                  = merge(var.tags, var.lambda_functions.example_lambda.custom_tags)
}
```

### 13. API Gateway v2

#### Add an API Gateway

**Step 1:** In `terraform.tfvars`, add to the `api_gateways` variable:

```hcl
api_gateways = {
  # ... existing APIs ...

  example_api = {
    name          = "example-api-gateway"
    description   = "Example API Gateway"
    protocol_type = "HTTP"
    cors_configuration = {
      allow_credentials = false
      allow_headers     = ["content-type", "x-amz-date", "authorization"]
      allow_methods     = ["GET", "POST", "PUT", "DELETE"]
      allow_origins     = ["*"]
      max_age          = 86400
    }
    custom_tags = {
      Application = "ExampleApp"
    }
  }
}
```

**Step 2:** In `main_api_gateway.tf`, add the module:

```hcl
# Example API Gateway
module "example_api_gateway" {
  source             = "../modules/api_gateway_v2_api"
  name               = var.api_gateways.example_api.name
  description        = var.api_gateways.example_api.description
  protocol_type      = var.api_gateways.example_api.protocol_type
  cors_configuration = var.api_gateways.example_api.cors_configuration
  tags               = merge(var.tags, var.api_gateways.example_api.custom_tags)
}
```

### 14. SNS Topics

#### Add an SNS Topic

**Step 1:** In `terraform.tfvars`, add to the `sns_topics` variable:

```hcl
sns_topics = {
  # ... existing topics ...

  example_topic = {
    name         = "example-sns-topic"
    display_name = "Example SNS Topic"
    custom_tags = {
      Application = "ExampleApp"
    }
  }
}
```

**Step 2:** In `main_sns.tf`, add the module:

```hcl
# Example SNS topic
module "example_sns_topic" {
  source       = "../modules/sns_topic"
  name         = var.sns_topics.example_topic.name
  display_name = var.sns_topics.example_topic.display_name
  tags         = merge(var.tags, var.sns_topics.example_topic.custom_tags)
}
```

### 15. SQS Queues

#### Add an SQS Queue

**Step 1:** In `terraform.tfvars`, add to the `sqs_queues` variable:

```hcl
sqs_queues = {
  # ... existing queues ...

  example_queue = {
    name                       = "example-sqs-queue"
    delay_seconds              = 0
    max_message_size           = 262144
    message_retention_seconds  = 1209600
    visibility_timeout_seconds = 30
    custom_tags = {
      Application = "ExampleApp"
    }
  }
}
```

**Step 2:** In `main_sqs.tf`, add the module:

```hcl
# Example SQS queue
module "example_sqs_queue" {
  source                     = "../modules/sqs"
  name                       = var.sqs_queues.example_queue.name
  delay_seconds              = var.sqs_queues.example_queue.delay_seconds
  max_message_size           = var.sqs_queues.example_queue.max_message_size
  message_retention_seconds  = var.sqs_queues.example_queue.message_retention_seconds
  visibility_timeout_seconds = var.sqs_queues.example_queue.visibility_timeout_seconds
  tags                       = merge(var.tags, var.sqs_queues.example_queue.custom_tags)
}
```

## Deployment Commands

Navigate to the specific environment directory and run:

```bash
# Initialize Terraform
terraform init

# Plan changes
terraform plan

# Apply changes
terraform apply

# Destroy resources (use with caution)
terraform destroy
```

## Best Practices

1. **Always run `terraform plan`** before applying changes
2. **Use meaningful resource names** that include the application and environment
3. **Apply consistent tagging** using the `custom_tags` parameter
4. **Test changes in a development environment** first
5. **Review the Terraform state** before making destructive changes
6. **Use version control** for all configuration changes
7. **Document any custom configurations** in the respective environment's README

## Troubleshooting

- **State Lock Issues**: Check DynamoDB table for stuck locks
- **Resource Dependencies**: Ensure dependent resources are created first
- **Permission Issues**: Verify AWS credentials and IAM permissions
- **Module Errors**: Check module source paths and variable names
- **Backend Issues**: Verify S3 bucket and DynamoDB table exist and are accessible
