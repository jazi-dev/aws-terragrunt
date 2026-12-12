# This module contains only S3 resources for application configuration.
data "aws_caller_identity" "current" {}

resource "aws_s3_bucket" "configuration" {
  bucket        = "${var.resource_prefix}-${data.aws_caller_identity.current.account_id}-config"
  force_destroy = var.force_destroy

  tags = merge(var.tags, {
    Name = "${var.resource_prefix}-config"
  })
}

resource "aws_s3_bucket_versioning" "configuration" {
  bucket = aws_s3_bucket.configuration.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "configuration" {
  bucket = aws_s3_bucket.configuration.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_public_access_block" "configuration" {
  bucket = aws_s3_bucket.configuration.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_object" "application_config" {
  bucket       = aws_s3_bucket.configuration.id
  key          = "application/config.json"
  content_type = "application/json"
  content = jsonencode({
    application = var.project_name
    environment = var.environment
    secret_arn  = var.secret_arn
  })

  depends_on = [
    aws_s3_bucket_server_side_encryption_configuration.configuration,
    aws_s3_bucket_versioning.configuration
  ]
}
