terraform {
  required_version = ">= 1.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 4.44.0"
    }
  }
  # ------------------------------------------------------------------------------
  # Terraform backend configuration for state management
  # ------------------------------------------------------------------------------
  backend "s3" {
    bucket         = "app-stage-application-tf-state"
    key            = "terraform.json"
    region         = "us-west-2"
    dynamodb_table = "app-stage-application-tf-state-lock"
    encrypt        = true
  }
}


