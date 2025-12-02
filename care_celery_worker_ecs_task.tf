module "worker_container_definition" {
  source                       = "cloudposse/ecs-container-definition/aws"
  version                      = "0.58.2"
  container_name               = "ohn-${var.environment}-${var.app}-celery_worker"
  container_image              = local.image
  container_memory             = 2048
  container_memory_reservation = 2048
  container_cpu                = 1024

  command = ["bash", "./scripts/celery_worker.sh"]

  log_configuration = {
    logDriver = "awslogs"
    options = {
      awslogs-region        = var.aws_region
      awslogs-group         = aws_cloudwatch_log_group.care_logs.name
      awslogs-stream-prefix = "api"
    }
  }
  environment = local.environment_variables
  secrets     = local.secret_environment_variables
}

module "worker_service_task" {
  source  = "cloudposse/ecs-alb-service-task/aws"
  version = "0.67.1"

  namespace                      = "ohn"
  stage                          = var.environment
  name                           = "${var.app}-celery_worker"
  alb_security_group             = module.backend_alb.security_group_id
  container_definition_json      = module.worker_container_definition.json_map_encoded_list
  ecs_cluster_arn                = module.ecs_cluster.cluster_arn
  launch_type                    = "FARGATE"
  vpc_id                         = module.vpc.vpc_id
  security_group_ids             = [aws_security_group.allow_database.id]
  subnet_ids                     = module.vpc.private_subnets
  ecs_load_balancers             = []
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

  runtime_platform = [{ cpu_architecture : "ARM64" }]

  task_exec_policy_arns = [aws_iam_policy.ecs_policy.arn]
  task_policy_arns      = [aws_iam_policy.ecs_policy.arn]
}
