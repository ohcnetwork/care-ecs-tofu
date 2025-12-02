resource "aws_cloudwatch_log_group" "care_logs" {
  name       = "ohn/${var.environment}/${var.app}"
  kms_key_id = module.kms_key.key_arn
  tags       = local.tags
}
