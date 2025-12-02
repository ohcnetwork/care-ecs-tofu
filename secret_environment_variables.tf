locals {
  secret_environment_variables = [
    {
      name      = "POSTGRES_PASSWORD"
      valueFrom = "/${var.environment}/${var.app}/database/master_password"
    },
    {
      name      = "REDIS_AUTH_TOKEN"
      valueFrom = "/${var.environment}/${var.app}/cache/auth_token"
    },
    {
      name      = "SECRET_KEY"
      valueFrom = "/${var.environment}/${var.app}/django/secret_key"
    },
    {
      name      = "METABASE_SECRET_KEY"
      valueFrom = "/${var.environment}/${var.app}/metabase/signing_secret"
    }
  ]
}