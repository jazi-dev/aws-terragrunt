variable "resource_prefix" {
  description = "Prefix used to name the S3 resources."
  type        = string
}

variable "project_name" {
  description = "Application name stored in the sample configuration object."
  type        = string
}

variable "environment" {
  description = "Environment name stored in the sample configuration object."
  type        = string
}

variable "secret_arn" {
  description = "Secrets Manager ARN referenced by the sample configuration."
  type        = string
}

variable "force_destroy" {
  description = "Allow Terraform to delete the bucket when it contains objects."
  type        = bool
  default     = false
}

variable "tags" {
  description = "Tags applied to all supported S3 resources."
  type        = map(string)
  default     = {}
}
