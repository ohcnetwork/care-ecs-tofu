module "metabase_rds_aurora_instance" {
  source  = "cloudposse/rds-cluster/aws"
  version = "1.17.0"

  namespace                             = "ohn"
  stage                                 = var.environment
  name                                  = "metabase"
  db_name                               = "metabase"
  admin_user                            = "postgres"
  admin_password                        = random_password.metabase_database_master.result
  db_port                               = 5432
  storage_encrypted                     = true
  egress_enabled                        = false
  engine                                = "aurora-postgresql"
  cluster_family                        = "aurora-postgresql15"
  cluster_size                          = 1
  instance_type                         = "db.t4g.medium"
  publicly_accessible                   = false
  retention_period                      = 10
  subnets                               = module.vpc.database_subnets
  vpc_id                                = module.vpc.vpc_id
  auto_minor_version_upgrade            = true
  allow_major_version_upgrade           = false
  apply_immediately                     = false
  maintenance_window                    = "Mon:03:00-Mon:04:00"
  copy_tags_to_snapshot                 = true
  backup_window                         = "22:00-03:00"
  kms_key_arn                           = module.kms_key.key_arn
  performance_insights_kms_key_id       = module.kms_key.key_arn
  performance_insights_enabled          = true
  performance_insights_retention_period = 7
  tags                                  = local.tags
  skip_final_snapshot                   = true
}

# Outputs
# ------------------------------------------------------------

output "metabase_db_instance_arn" {
  value       = module.metabase_rds_aurora_instance.arn
  description = "ARN of the instance"
}

output "metabase_db_instance_address" {
  value       = module.metabase_rds_aurora_instance.endpoint
  description = "DNS Endpoint of the instance"
}

output "metabase_database_security_group_id" {
  value       = module.metabase_rds_aurora_instance.security_group_id
  description = "ID of the Security Group"
}
