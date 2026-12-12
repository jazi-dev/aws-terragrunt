variable "project_name" {
  description = "Short lowercase name used as a prefix for AWS resources."
  type        = string
  default     = "education"

  validation {
    condition     = can(regex("^[a-z0-9-]+$", var.project_name))
    error_message = "project_name may contain only lowercase letters, numbers, and hyphens."
  }
}

variable "environment" {
  description = "Deployment environment."
  type        = string

  validation {
    condition     = contains(["dev", "staging", "prod", "test"], var.environment)
    error_message = "environment must be dev, staging, prod or test."
  }
}

variable "s3_force_destroy" {
  description = "Allow Terraform to delete the configuration bucket when it contains objects."
  type        = bool
  default     = false
}

variable "secret_recovery_window_days" {
  description = "Number of days Secrets Manager waits before permanently deleting the secret."
  type        = number
  default     = 7

  validation {
    condition     = var.secret_recovery_window_days == 0 || (var.secret_recovery_window_days >= 7 && var.secret_recovery_window_days <= 30)
    error_message = "secret_recovery_window_days must be 0 or between 7 and 30."
  }
}

variable "ecr_image_tag_mutability" {
  description = "Whether image tags in the ECR repository can be overwritten."
  type        = string
  default     = "IMMUTABLE"

  validation {
    condition     = contains(["MUTABLE", "IMMUTABLE"], var.ecr_image_tag_mutability)
    error_message = "ecr_image_tag_mutability must be MUTABLE or IMMUTABLE."
  }
}

variable "ecr_images_to_keep" {
  description = "Maximum number of tagged container images retained by ECR."
  type        = number
  default     = 10

  validation {
    condition     = var.ecr_images_to_keep >= 1
    error_message = "ecr_images_to_keep must be at least 1."
  }
}

variable "ecr_force_delete" {
  description = "Allow Terraform to delete the ECR repository when it contains images."
  type        = bool
  default     = false
}

variable "tags" {
  description = "Additional tags applied to all supported resources."
  type        = map(string)
  default     = {}
}
