module "database_password_secret" {
  source  = "cloudposse/ssm-parameter-store/aws"
  version = "0.11.0"

  parameter_write = [
    {
      name        = "/${var.environment}/${var.app}/database/master_password"
      value       = random_password.database_master.result
      type        = "SecureString"
      overwrite   = "true"
      description = "${var.app} Database master password in ${var.environment}"
    }
  ]
  tags    = local.tags
  kms_arn = module.kms_key.key_arn
}

module "metabase_database_password_secret" {
  source  = "cloudposse/ssm-parameter-store/aws"
  version = "0.11.0"

  parameter_write = [
    {
      name        = "/${var.environment}/metabase/database/master_password"
      value       = random_password.metabase_database_master.result
      type        = "SecureString"
      overwrite   = "true"
      description = "Metabase Database master password in ${var.environment}"
    }
  ]
  tags    = local.tags
  kms_arn = module.kms_key.key_arn
}


module "redis_auth_token_secret" {
  source  = "cloudposse/ssm-parameter-store/aws"
  version = "0.11.0"

  parameter_write = [
    {
      name        = "/${var.environment}/${var.app}/cache/auth_token"
      value       = random_password.redis_auth_token.result
      type        = "SecureString"
      overwrite   = "true"
      description = "${var.app} Redis auth token in ${var.environment}"
    }
  ]
  tags    = local.tags
  kms_arn = module.kms_key.key_arn
}

module "django_secret" {
  source  = "cloudposse/ssm-parameter-store/aws"
  version = "0.11.0"

  parameter_write = [
    {
      name        = "/${var.environment}/${var.app}/django/secret_key"
      value       = random_password.django_secret_key.result
      type        = "SecureString"
      overwrite   = "true"
      description = "${var.app} Django Secret key in ${var.environment}"
    }
  ]
  tags    = local.tags
  kms_arn = module.kms_key.key_arn
}

module "metabase_jwt_secret" {
  source  = "cloudposse/ssm-parameter-store/aws"
  version = "0.11.0"

  parameter_write = [
    {
      name        = "/${var.environment}/${var.app}/metabase/signing_secret"
      value       = var.metabase_signing_secret
      type        = "SecureString"
      overwrite   = "true"
      description = "${var.app} Metabase Signing Secret in ${var.environment}"
    }
  ]
  tags    = local.tags
  kms_arn = module.kms_key.key_arn
}

