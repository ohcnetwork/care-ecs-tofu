resource "random_password" "database_master" {
  length           = 16
  special          = true
  override_special = "_!^"
}

resource "random_password" "metabase_database_master" {
  length           = 16
  special          = true
  override_special = "_!^"
}


resource "random_password" "redis_auth_token" {
  length  = 64
  special = false
}

resource "random_password" "django_secret_key" {
  length  = 16
  special = true
}