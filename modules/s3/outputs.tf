output "bucket_name" {
  description = "Name of the private configuration bucket."
  value       = aws_s3_bucket.configuration.id
}

output "object_key" {
  description = "Key of the sample application configuration object."
  value       = aws_s3_object.application_config.key
}
