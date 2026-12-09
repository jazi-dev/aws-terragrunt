
# Load shared Terragrunt configuration from the parent directory.
include "root" {
  path = find_in_parent_folders("root.hcl")
}

# Define the Terraform module used for the staging environment.
terraform {
  source = "../../modules//app-foundation"
}

# Staging-specific configuration and input variables.
inputs = {
  environment                 = "staging"
  project_name                = "education"

  # S3 bucket settings.
  s3_force_destroy            = true

  # Secrets Manager recovery settings.
  secret_recovery_window_days = 0

  # ECR repository configuration.
  ecr_image_tag_mutability    = "IMMUTABLE"
  ecr_images_to_keep          = 10
  ecr_force_delete            = true

  # Resource tags for identification and management.
  tags = {
    Course = "Phase2-Session8"
    Owner  = "Staging"
  }
}