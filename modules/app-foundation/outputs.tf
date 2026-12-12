output "configuration_bucket_name" {
  description = "Name of the private S3 configuration bucket."
  value       = module.s3.bucket_name
}

output "configuration_object_key" {
  description = "Key of the sample non-sensitive application configuration."
  value       = module.s3.object_key
}

output "secret_arn" {
  description = "ARN of the Secrets Manager secret container."
  value       = module.secrets_manager.secret_arn
}

output "ecr_repository_name" {
  description = "Name of the ECR repository."
  value       = module.ecr.repository_name
}

output "ecr_repository_url" {
  description = "URL used to tag and push container images."
  value       = module.ecr.repository_url
}
