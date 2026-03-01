# Enterprise Infrastructure: Terraform Import & Normalization

![Terraform](https://img.shields.io/badge/terraform-%235835CC.svg?style=for-the-badge&logo=terraform&logoColor=white)
![AWS](https://img.shields.io/badge/AWS-%23FF9900.svg?style=for-the-badge&logo=amazon-aws&logoColor=white)

## 📌 Project Overview
This repository showcases a large-scale infrastructure-as-code (IaC) migration and normalization project. The challenge involved taking a massive, manually provisioned cloud environment and bringing it under rigorous version control using **Terraform**.

The project demonstrates the end-to-end lifecycle of an infrastructure import: from architecture visualization and resource identification to state management and modular normalization.

## 🚀 The Migration Story
In this project, I handled the transition of a complex enterprise environment. The process followed a structured, non-destructive path to ensure zero downtime and high confidence in the resulting state.

### Phase 1: Architecture Visualization & Discovery
Using **Cloudvis**, I first reverse-engineered the existing manual infrastructure into high-fidelity architecture diagrams. This provided a blueprint for the target Terraform modules and helped identify naming inconsistencies across accounts.

### Phase 2: Foundational Networking Import
Infrastructure was imported in layers, starting with the networking baseline. This included VPCs, Subnets, and Security Groups. Importing these first ensured that connectivity rules were established before any compute resources were brought into the state.

### Phase 3: Application Infrastructure Normalization
Once the foundation was solid, I imported the application-specific resources (EC2, S3, IAM, Load Balancers). During this phase, resources were not just imported but **normalized**—standardizing tags, security group rules, and IAM policies to meet enterprise compliance standards.

## 🛠️ Key Features
- **Modular Architecture**: 20+ reusable modules for diverse AWS services.
- **Import Strategy**: Real-world examples of using Terraform `import` blocks for brownfield environments.
- **Normalization Patterns**: Standardized resource naming and tagging conventions.
- **Runbook-Driven Operations**: Comprehensive guides for ongoing infrastructure management.

## 📂 Repository Structure
- `modules/`: A library of reusable service-level Terraform modules.
- `app-staging/`: A sample environment demonstrating the import and normalization of core resources (Networking, Compute, Storage, IAM).
- `RUNBOOK.md`: detailed operational guide for managing the infrastructure post-migration.
- `Portfolio_Info.md`: (Excluded via .gitignore) Supplementary information for recruitment and portfolio display.

## 📖 Step-by-Step Guide
For a detailed, step-by-step walkthrough of how this migration was performed, please refer to the [Migration Guide](./MIGRATION_GUIDE.md).

## 🏗️ Getting Started
1. **Initialize State**:
   ```bash
   cd app-staging
   terraform init
   ```
2. **Review the Import Blocks**:
   Check `import.tf` to see how legacy resources are mapped to the new modular structure.
3. **Plan & Apply**:
   ```bash
   terraform plan
   terraform apply
   ```

---
*Note: This repository is a sanitized version of a real-world enterprise project, designed to demonstrate IaC proficiency and migration strategy.*