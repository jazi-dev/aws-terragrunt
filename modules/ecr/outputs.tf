output "repository_name" {
  description = "Name of the ECR repository."
  value       = aws_ecr_repository.application.name
}

output "repository_url" {
  description = "URL used to tag and push container images."
  value       = aws_ecr_repository.application.repository_url
}
