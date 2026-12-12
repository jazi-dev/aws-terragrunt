# Preserve existing state addresses after splitting the original module.
moved {
  from = aws_s3_bucket.configuration
  to   = module.s3.aws_s3_bucket.configuration
}

moved {
  from = aws_s3_bucket_versioning.configuration
  to   = module.s3.aws_s3_bucket_versioning.configuration
}

moved {
  from = aws_s3_bucket_server_side_encryption_configuration.configuration
  to   = module.s3.aws_s3_bucket_server_side_encryption_configuration.configuration
}

moved {
  from = aws_s3_bucket_public_access_block.configuration
  to   = module.s3.aws_s3_bucket_public_access_block.configuration
}

moved {
  from = aws_s3_object.application_config
  to   = module.s3.aws_s3_object.application_config
}

moved {
  from = aws_secretsmanager_secret.application
  to   = module.secrets_manager.aws_secretsmanager_secret.application
}

moved {
  from = aws_ecr_repository.application
  to   = module.ecr.aws_ecr_repository.application
}

moved {
  from = aws_ecr_lifecycle_policy.application
  to   = module.ecr.aws_ecr_lifecycle_policy.application
}
