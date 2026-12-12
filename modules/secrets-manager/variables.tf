variable "resource_prefix" {
  description = "Prefix used to name the secret."
  type        = string
}

variable "environment" {
  description = "Environment described by the secret."
  type        = string
}

variable "recovery_window_in_days" {
  description = "Days Secrets Manager waits before permanently deleting the secret."
  type        = number
  default     = 7

  validation {
    condition     = var.recovery_window_in_days == 0 || (var.recovery_window_in_days >= 7 && var.recovery_window_in_days <= 30)
    error_message = "recovery_window_in_days must be 0 or between 7 and 30."
  }
}

variable "tags" {
  description = "Tags applied to the secret."
  type        = map(string)
  default     = {}
}
