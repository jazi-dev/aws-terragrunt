# This module contains only Secrets Manager resources.
resource "aws_secretsmanager_secret" "application" {
  name                    = "${var.resource_prefix}/application"
  description             = "Application secret container for the ${var.environment} environment."
  recovery_window_in_days = var.recovery_window_in_days

  tags = merge(var.tags, {
    Name = "${var.resource_prefix}-application-secret"
  })
}
