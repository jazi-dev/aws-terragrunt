locals {
  aws_region = "eu-north-1"
  account_id = get_aws_account_id()
}

# Terragrunt creates and configures this shared backend bucket automatically.
# Each environment receives a different state object key.
remote_state {
  backend = "s3"

  generate = {
    path      = "backend.tf"
    if_exists = "overwrite_terragrunt"
  }

  config = {
    bucket       = "education-session8-tfstate-${local.account_id}"
    key          = "${path_relative_to_include()}/terraform.tfstate"
    region       = local.aws_region
    encrypt      = true
    use_lockfile = true

    s3_bucket_tags = {
      ManagedBy = "Terragrunt"
      Project   = "education"
      Purpose   = "Terraform state"
    }
  }
}

# Every environment uses the same generated AWS provider configuration.
generate "provider" {
  path      = "provider.tf"
  if_exists = "overwrite_terragrunt"

  contents = <<-EOF
    provider "aws" {
      region = "${local.aws_region}"

      default_tags {
        tags = {
          ManagedBy = "Terragrunt"
          Project   = "education"
        }
      }
    }
  EOF
}
