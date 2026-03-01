# Step-by-Step Migration Guide: Manual to Terraform

This document outlines the systematic approach used to import and normalize a massive, manually provisioned cloud environment.

## Step 1: Resource Discovery & Architecture Mapping
Before writing a single line of HCL, it was critical to understand the current state.
- **Tooling**: Cloudvis was used to crawl the AWS environment and generate live architecture diagrams.
- **Outcome**: Identified critical dependencies—especially looking for interconnected security groups and shared IAM roles.

## Step 2: Designing Reusable Modules
To avoid "monolithic state" syndrome, I built a library of small, focused modules.
- **Pattern**: Each module handles a single AWS service (e.g., `s3_bucket`, `security_group`).
- **Standardization**: Enforced mandatory tags and encryption settings at the module level.

## Step 3: Foundational Networking Import
We started with the "lowest" layer of the stack to ensure dependencies were available for later resources.
- **Focus**: VPC, subnets, and security groups.
- **Process**: 
    1. Define the `aws_vpc` resource in Terraform.
    2. Add an `import` block with the existing VPC ID.
    3. Run `terraform plan` and refactor the HCL until the "drift" was zero.

## Step 4: Security Group Normalization
Existing security groups often had broad rules and inconsistent naming.
- **Action**: During the import, I refactored rules into the dynamic blocks used in our `security_group` module.
- **Result**: Reduced the number of orphan security groups and tightened the blast radius.

## Step 5: Application Infrastructure Import
With networking established, we moved to the application layer.
- **Resources**: EC2 instances, S3 buckets, and IAM roles.
- **Strategy**: Used the newly established networking outputs to link these resources together programmatically.
- **Example**: See the `app-staging/import.tf` file for actual implementation syntax.

## Step 6: Validation & Runbook Handoff
The final step was ensuring that the operations team could manage the environment.
- **Validation**: Performed non-destructive `terraform plan` cycles across all accounts.
- **Documentation**: Authored the `RUNBOOK.md` to provide clear instructions for future changes.

---
**Summary**: By following this tiered approach—Networking -> IAM -> Compute/Storage—we successfully migrated a complex enterprise environment into a deterministic, manageable state without disturbing live traffic.
