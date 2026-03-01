# ==============================================================================
# S3 Storage
# ==============================================================================
# S3 bucket for SSM diagnosis and troubleshooting
module "ssm_diagnosis_stage_bucket" {
  source            = "../modules/s3_bucket"
  bucket_name       = var.s3_buckets.ssm_diagnosis.bucket_name
  force_destroy     = var.s3_buckets.ssm_diagnosis.force_destroy
  versioning        = var.s3_buckets.ssm_diagnosis.versioning
  enable_encryption = var.s3_buckets.ssm_diagnosis.enable_encryption
  sse_algorithm     = var.s3_buckets.ssm_diagnosis.sse_algorithm
  logging_enabled   = var.s3_buckets.ssm_diagnosis.logging_enabled
  bucket_policy     = templatefile("${path.module}/templates/s3_policy/${var.s3_buckets.ssm_diagnosis.bucket_policy}.tftpl", { bucket_name = var.s3_buckets.ssm_diagnosis.bucket_name })
  tags              = var.s3_buckets.ssm_diagnosis.custom_tags
}