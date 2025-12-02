# Database Access

resource "aws_security_group" "allow_metabase_database" {
  name        = "ohn-${var.environment}-metabase-allow_database"
  description = "Allow Database traffic to Metabase in ${var.environment}"
  vpc_id      = module.vpc.vpc_id

  tags = {
    Name = "allow_database access"
  }
}

resource "aws_security_group_rule" "metabase_allow_rds_access" {
  description              = "Allow ingress from ${var.app} in ${var.environment} to DB"
  type                     = "ingress"
  security_group_id        = module.metabase_rds_aurora_instance.security_group_id
  from_port                = 5432
  to_port                  = 5432
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.allow_metabase_database.id
}


resource "aws_security_group_rule" "metabase_allow_database_ingress" {
  description              = "Allow ingress from ${var.app} in ${var.environment} to Database"
  type                     = "egress"
  security_group_id        = aws_security_group.allow_metabase_database.id
  from_port                = 5432
  to_port                  = 5432
  protocol                 = "tcp"
  source_security_group_id = module.metabase_rds_aurora_instance.security_group_id
}

resource "aws_security_group_rule" "metabase_allow_lb_ecs" {
  description              = "Allow LB to access ECS"
  type                     = "ingress"
  security_group_id        = module.metabase_ecs_service_task.service_security_group_id
  from_port                = 3000
  to_port                  = 3000
  protocol                 = "tcp"
  source_security_group_id = module.metabase_alb.security_group_id
}



resource "aws_security_group_rule" "metabase_care_allow_rds_access" {
  description              = "Allow ingress from Metabase in ${var.environment} to DB"
  type                     = "ingress"
  security_group_id        = module.rds_aurora_instance.security_group_id
  from_port                = 5432
  to_port                  = 5432
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.allow_metabase_database.id
}

resource "aws_security_group_rule" "metabase_care_allow_database_ingress" {
  description              = "Allow ingress from Metabase in ${var.environment} to Database"
  type                     = "egress"
  security_group_id        = aws_security_group.allow_metabase_database.id
  from_port                = 5432
  to_port                  = 5432
  protocol                 = "tcp"
  source_security_group_id = module.rds_aurora_instance.security_group_id
}