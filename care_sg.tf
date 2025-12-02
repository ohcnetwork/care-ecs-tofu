# Database Access

resource "aws_security_group" "allow_database" {
  name        = "ohn-${var.environment}-${var.app}-allow_database"
  description = "Allow Database traffic to ${var.app} in ${var.environment}"
  vpc_id      = module.vpc.vpc_id

  tags = {
    Name = "allow_database access"
  }
}

resource "aws_security_group_rule" "allow_rds_access" {
  description              = "Allow ingress from ${var.app} in ${var.environment} to DB"
  type                     = "ingress"
  security_group_id        = module.rds_aurora_instance.security_group_id
  from_port                = 5432
  to_port                  = 5432
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.allow_database.id
}

# Redis Access

resource "aws_security_group_rule" "allow_redis_access" {
  description              = "Allow ingress from ${var.app} in ${var.environment} to DB"
  type                     = "ingress"
  security_group_id        = module.redis.security_group_id
  from_port                = 6379
  to_port                  = 6379
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.allow_database.id
}


resource "aws_security_group_rule" "allow_redis_ingress" {
  description              = "Allow ingress from ${var.app} in ${var.environment} to Redis"
  type                     = "egress"
  security_group_id        = aws_security_group.allow_database.id
  from_port                = 6379
  to_port                  = 6379
  protocol                 = "tcp"
  source_security_group_id = module.redis.security_group_id
}

resource "aws_security_group_rule" "allow_database_ingress" {
  description              = "Allow ingress from ${var.app} in ${var.environment} to Database"
  type                     = "egress"
  security_group_id        = aws_security_group.allow_database.id
  from_port                = 5432
  to_port                  = 5432
  protocol                 = "tcp"
  source_security_group_id = module.rds_aurora_instance.security_group_id
}

resource "aws_security_group_rule" "allow_lb_ecs" {
  description              = "Allow LB to access ECS"
  type                     = "ingress"
  security_group_id        = module.ecs_api_service_task.service_security_group_id
  from_port                = 9000
  to_port                  = 9000
  protocol                 = "tcp"
  source_security_group_id = module.backend_alb.security_group_id
}


