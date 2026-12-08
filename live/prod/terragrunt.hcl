include "root" {
  path = find_in_parent_folders("root.hcl")
}

terraform {
  source = "../../modules//app-foundation"
}

inputs = {
  environment                 = "prod"
  project_name                = "education"
  s3_force_destroy            = true
  secret_recovery_window_days = 0
  ecr_image_tag_mutability    = "IMMUTABLE"
  ecr_images_to_keep          = 20
  ecr_force_delete            = true

  tags = {
    Course = "Phase2-Session8"
    Owner  = "Production"
  }
}
