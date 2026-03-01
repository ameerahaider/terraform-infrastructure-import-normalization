# Sample Environment: Infrastructure Normalization

This directory contains the Terraform configuration for a sample environment (Staging/Production hybrid) demonstrating the infrastructure normalization and import process.

## 📌 Environment Overview
- **Project**: Enterprise Infrastructure Stack
- **Environment**: Sample Production-Ready
- **Region**: us-west-2
- **Core Strategy**: Brownfield Import & Modularization

## 📂 Structure & Components
The infrastructure is organized into functional layers, as defined in the following files:

### Core Configuration
- `versions.tf`: Terraform versioning and S3 remote backend configuration.
- `providers.tf`: AWS provider setup.
- `import.tf`: **[IMPORTANT]** Demonstration of using `import` blocks to bring legacy manual infrastructure into Terraform state.
- `variables.tf` & `terraform.tfvars`: Environment-specific variable definitions and standardized values.

### Resource Definitions
- `main_security_groups.tf`: Normalized security group definitions with dynamic rules.
- `main_ec2_instances.tf`: Deployment of management and application-template servers.
- `main_iam.tf`: Standardized IAM roles, instance profiles, and policy attachments.
- `main_s3_buckets.tf`: Secure, encrypted buckets for application assets and diagnostics.

## 🔄 The Import Process
This environment was brought under management using a structured import workflow:
1. **Definition**: Resources were first defined in the HCL files (using the `modules/` catalog).
2. **Identification**: Resource IDs were identified in the existing AWS environment.
3. **Import**: The `import` block (see `import.tf`) was used to map legacy IDs to the new Terraform addresses.
4. **Validation**: `terraform plan` was used to ensure the HCL perfectly matched the existing infrastructure, eliminating drift.

## 🛠️ Usage
1. **Initialization**:
   ```bash
   terraform init
   ```
2. **Plan & Validation**:
   ```bash
   terraform plan
   ```
3. **Apply State Management**:
   ```bash
   terraform apply
   ```

## 🔐 Security & Compliance
- **Encryption**: All S3 buckets are encrypted by default with AES256.
- **Least Privilege**: IAM roles use granular templates for logging and S3 access.
- **Network Control**: Security groups are layered, separating management access from internal service traffic.

---
*Reference: For detailed resource lifecycle operations, see the global [RUNBOOK.md](../RUNBOOK.md).*
