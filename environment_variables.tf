locals {
  environment_variables = [
    {
      name  = "POSTGRES_DB"
      value = "care_db"
    },
    {
      name  = "POSTGRES_USER"
      value = "postgres"
    },
    {
      name  = "POSTGRES_HOST"
      value = module.rds_aurora_instance.endpoint
    },
    {
      name  = "POSTGRES_PORT"
      value = "5432"
    },
    {
      name  = "DJANGO_SETTINGS_MODULE"
      value = "config.settings.production"
    },
    {
      name  = "REDIS_HOST"
      value = module.redis.endpoint
    },
    {
      name  = "REDIS_PORT"
      value = "6379"
    },
    {
      name  = "REDIS_DATABASE"
      value = 0
    },
    {
      name  = "ENVIRONMENT"
      value = var.environment
    },
    {
      name  = "SENTRY_ENVIRONMENT"
      value = "kerala-care-${var.environment}"
    },
    {
      name  = "SENTRY_DSN"
      value = "https://e04de58616dcffcdf07bc988e3ef0980@o371117.ingest.us.sentry.io/5182842"
    },
    {
      name  = "SENTRY_TRACES_SAMPLE_RATE"
      value = "0.8"
    },
    {
      name  = "SENTRY_PROFILES_SAMPLE_RATE"
      value = "0.8"
    },
    {
      name  = "CORS_ALLOWED_ORIGINS"
      value = "[\"https://${var.cdn_domain_name}\"]"
    },
    {
      name  = "DISABLE_COLLECTSTATIC"
      value = "1"
    },
    {
      name  = "AUTH_USER_MODEL"
      value = "users.User"
    },
    {
      name  = "DJANGO_SECURE_SSL_REDIRECT"
      value = "False"
    },
    {
      name  = "BUCKET_PROVIDER"
      value = "AWS_ROLE_BASED"
      }, {
      name  = "BUCKET_REGION"
      value = var.aws_region
      }, {
      name  = "FILE_UPLOAD_BUCKET"
      value = module.patient_bucket.s3_bucket_id
      }, {
      name  = "FACILITY_S3_BUCKET"
      value = module.facility_cdn.s3_bucket
    },
    {
      name  = "SNS_ROLE_BASED_MODE"
      value = "true"
    },
    {
      name  = "DJANGO_EMAIL_BACKEND"
      value = "anymail.backends.amazon_ses.EmailBackend"
    },
    {
      name  = "EMAIL_FROM"
      value = "KeralaCare <no-reply@care.kerala.gov.in>"
    },
    {
      name  = "SNOWSTORM_DEPLOYMENT_URL"
      value = var.create_terminology_server ? "http://${module.terminology_server_instance.private_ip}/fhir" : var.alternate_terminology_server_url
    },
    {
      name  = "FACILITY_CDN"
      value = "https://${var.facility_cdn_name}"
    },
    {
      name  = "CURRENT_DOMAIN"
      value = "https://${var.cdn_domain_name}"
    },
    {
      name  = "OTP_SMS_TEMPLATE_PATH"
      value = "Kerala Care Login, OTP {{random_otp}}.  Please do not share this Confidential Login Token with anyone else"
    },
    {
      name  = "USE_SMS"
      value = var.use_sms
    },
    {
      name  = "MAINTAIN_PATIENT_PHONE_NUMBER_IDENTIFIER"
      value = "True"
    },
    {
      name  = "METABASE_SITE_URL"
      value = var.metabase_deployment_url
    },
    {
      name  = "ADDITIONAL_PLUGS"
      value = var.additional_plug_configs
    }
  ]
}

