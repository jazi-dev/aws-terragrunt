output "secret_arn" {
  description = "ARN of the application secret container."
  value       = aws_secretsmanager_secret.application.arn
}
