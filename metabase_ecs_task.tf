
module "metabase_container_definition" {
  source          = "cloudposse/ecs-container-definition/aws"
  version         = "0.58.2"
  container_name  = "ohn-${var.environment}-metabase"
  container_image = "metabase/metabase:v0.52.4.6"
  port_mappings = [
    {
      containerPort = 3000
      hostPort      = 3000
      protocol      = "tcp"
    }
  ]
  container_memory             = 2048
  container_memory_reservation = 2048
  container_cpu                = 1024

  log_configuration = {
    logDriver = "awslogs"
    options = {
      awslogs-region        = var.aws_region
      awslogs-group         = aws_cloudwatch_log_group.care_logs.name
      awslogs-stream-prefix = "metabase"
    }
  }
  environment = [
    {
      name  = "MB_DB_TYPE"
      value = "postgres"
      }, {
      name  = "MB_DB_DBNAME"
      value = "metabase"
      }, {
      name  = "MB_DB_PORT"
      value = 5432
      }, {
      name  = "MB_DB_USER"
      value = "postgres"
      }, {
      name  = "MB_DB_HOST"
      value = module.metabase_rds_aurora_instance.endpoint
    }

  ]
  secrets = [
    {
      name      = "MB_DB_PASS"
      valueFrom = "/${var.environment}/metabase/database/master_password"
    }
  ]
}

module "metabase_ecs_service_task" {
  source  = "cloudposse/ecs-alb-service-task/aws"
  version = "0.67.1"

  namespace                 = "ohn"
  stage                     = var.environment
  name                      = "metabase"
  alb_security_group        = module.metabase_alb.security_group_id
  container_definition_json = module.metabase_container_definition.json_map_encoded_list
  ecs_cluster_arn           = module.ecs_cluster.cluster_arn
  launch_type               = "FARGATE"
  vpc_id                    = module.vpc.vpc_id
  security_group_ids        = [aws_security_group.allow_metabase_database.id]
  subnet_ids                = module.vpc.private_subnets
  ecs_load_balancers = [{ elb_name = ""
    container_name = "ohn-${var.environment}-metabase"
    container_port = 3000
  target_group_arn = module.metabase_alb.target_group_arns[0] }]
  tags                           = local.tags
  ignore_changes_task_definition = false
  network_mode                   = "awsvpc"
  exec_enabled                   = true
  #  health_check_grace_period_seconds  = 100

  deployment_minimum_healthy_percent = 100
  deployment_maximum_percent         = 200
  desired_count                      = 1
  task_memory                        = 2048
  task_cpu                           = 1024

  container_port = 3000

  runtime_platform = [{ cpu_architecture : "X86_64" }]

  task_exec_policy_arns = [aws_iam_policy.ecs_policy.arn]
  task_policy_arns      = [aws_iam_policy.ecs_policy.arn]
}
