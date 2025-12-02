module "redis" {
  source                     = "cloudposse/elasticache-redis/aws"
  version                    = "1.7.0"
  availability_zones         = local.azs
  vpc_id                     = module.vpc.vpc_id
  subnets                    = module.vpc.elasticache_subnets
  allowed_security_group_ids = []
  instance_type              = var.cache_instance_type
  apply_immediately          = true
  automatic_failover_enabled = true
  engine                     = "valkey"
  engine_version             = "8.0"
  family                     = "valkey8"
  at_rest_encryption_enabled = true
  transit_encryption_enabled = true
  kms_key_id                 = module.kms_key.key_arn
  multi_az_enabled           = true
  cluster_mode_enabled       = false
  cluster_size               = 2
  auto_minor_version_upgrade = true
  auth_token                 = random_password.redis_auth_token.result
  description                = "Redis for ${var.app} in ${var.environment}"
  name                       = "ohn-${var.environment}-${var.app}"
  allow_all_egress           = false
  tags                       = local.tags
}


output "cache_cluster_id" {
  value       = module.redis.id
  description = "Redis cluster ID"
}

output "cache_cluster_arn" {
  value       = module.redis.arn
  description = "Elasticache Replication Group ARN"
}

output "cache_cluster_enabled" {
  value       = module.redis.cluster_enabled
  description = "Indicates if cluster mode is enabled"
}

output "cache_engine_version_actual" {
  value       = module.redis.engine_version_actual
  description = "The running version of the cache engine"
}

output "cache_cluster_security_group_id" {
  value       = module.redis.security_group_id
  description = "Cluster Security Group ID"
}

output "cache_cluster_endpoint" {
  value       = module.redis.endpoint
  description = "Redis primary endpoint"
}

output "cache_cluster_reader_endpoint_address" {
  value       = module.redis.reader_endpoint_address
  description = "Redis non-cluster reader endpoint"
}

output "cache_cluster_host" {
  value       = module.redis.host
  description = "Redis hostname"
}
