# This composition module contains no AWS resources of its own. It connects
# the focused S3, Secrets Manager, and ECR child modules.
locals {
  resource_prefix = "${var.project_name}-${var.environment}"
  common_tags = merge(
    {
      Environment = var.environment
      ManagedBy   = "Terraform"
      Project     = var.project_name
    },
    var.tags
  )
}

module "secrets_manager" {
  source = "../secrets-manager"

  resource_prefix         = local.resource_prefix
  environment             = var.environment
  recovery_window_in_days = var.secret_recovery_window_days
  tags                    = local.common_tags
}

module "s3" {
  source = "../s3"

  resource_prefix = local.resource_prefix
  project_name    = var.project_name
  environment     = var.environment
  secret_arn      = module.secrets_manager.secret_arn
  force_destroy   = var.s3_force_destroy
  tags            = local.common_tags
}

module "ecr" {
  source = "../ecr"

  resource_prefix      = local.resource_prefix
  image_tag_mutability = var.ecr_image_tag_mutability
  images_to_keep       = var.ecr_images_to_keep
  force_delete         = var.ecr_force_delete
  tags                 = local.common_tags
}
