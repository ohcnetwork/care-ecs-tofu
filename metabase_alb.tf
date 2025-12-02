module "metabase_alb" {
  source  = "terraform-aws-modules/alb/aws"
  version = "8.5.0"

  name = "ohn-${var.environment}-metabase"

  load_balancer_type = "application"

  vpc_id          = module.vpc.vpc_id
  subnets         = module.vpc.public_subnets
  security_groups = []
  internal        = false

  #  access_logs = {
  #    bucket = "my-alb-logs"
  #  }
  security_group_rules = {
    ingress_all_https = {
      type        = "ingress"
      from_port   = 443
      to_port     = 443
      protocol    = "tcp"
      description = "HTTPS web traffic"
      cidr_blocks = ["0.0.0.0/0"]
    }
    ingress_all_http = {
      type        = "ingress"
      from_port   = 80
      to_port     = 80
      protocol    = "tcp"
      description = "HTTP web traffic"
      cidr_blocks = ["0.0.0.0/0"]
    }
    ingress_all_icmp = {
      type        = "ingress"
      from_port   = -1
      to_port     = -1
      protocol    = "icmp"
      description = "ICMP"
      cidr_blocks = ["0.0.0.0/0"]
    }
    egress_all = {
      type        = "egress"
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_blocks = ["0.0.0.0/0"]
    }
  }
  target_groups = [
    {
      name_prefix      = "be"
      backend_protocol = "HTTP"
      backend_port     = 80
      target_type      = "ip"
      health_check = {
        enabled             = true
        interval            = 30
        path                = "/api/health"
        port                = "traffic-port"
        healthy_threshold   = 2
        unhealthy_threshold = 10
        timeout             = 20
        protocol            = "HTTP"
        matcher             = "200"
      }
    }
  ]


  https_listeners = [
    {
      port               = 443
      protocol           = "HTTPS"
      target_group_index = 0
      certificate_arn    = module.metabase_acm_request_certificate.arn
    }
  ]

  tags = local.tags
}

resource "aws_wafv2_web_acl_association" "metabase_alb_waf" {
  resource_arn = module.metabase_alb.lb_arn
  web_acl_arn  = aws_wafv2_web_acl.lb.arn
}



