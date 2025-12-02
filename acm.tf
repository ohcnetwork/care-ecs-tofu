module "acm_request_certificate" {
  source  = "cloudposse/acm-request-certificate/aws"
  version = "0.16.3"

  providers = {
    aws = aws.us-east-1
  }

  domain_name                       = var.cdn_domain_name
  process_domain_validation_options = true
  zone_id                           = data.aws_route53_zone.external.id
  zone_name                         = data.aws_route53_zone.external.name
  ttl                               = "300"
}


module "backend_acm_request_certificate" {
  source  = "cloudposse/acm-request-certificate/aws"
  version = "0.16.3"

  domain_name                       = var.backend_domain_name
  process_domain_validation_options = true
  zone_id                           = data.aws_route53_zone.external.id
  zone_name                         = data.aws_route53_zone.external.name
  ttl                               = "300"
}

module "landing_acm_request_certificate" {
  source  = "cloudposse/acm-request-certificate/aws"
  version = "0.16.3"

  providers = {
    aws = aws.us-east-1
  }

  domain_name                       = var.landing_dns_name
  process_domain_validation_options = true
  zone_id                           = data.aws_route53_zone.landing_zone.id
  zone_name                         = data.aws_route53_zone.landing_zone.name
  ttl                               = "300"
}

module "facility_cdn_request_certificate" {
  source  = "cloudposse/acm-request-certificate/aws"
  version = "0.16.3"

  providers = {
    aws = aws.us-east-1
  }

  domain_name                       = var.facility_cdn_name
  process_domain_validation_options = true
  zone_id                           = data.aws_route53_zone.external.id
  zone_name                         = data.aws_route53_zone.external.name
  ttl                               = "300"
}

# Connect LB to DNS Record
resource "aws_route53_record" "cname_route53_record" {
  zone_id = data.aws_route53_zone.external.id
  name    = var.backend_domain_name
  type    = "CNAME"
  ttl     = "60"
  records = [module.backend_alb.lb_dns_name]
}

# Metabase
module "metabase_acm_request_certificate" {
  source  = "cloudposse/acm-request-certificate/aws"
  version = "0.16.3"

  domain_name                       = var.metabase_domain_name
  process_domain_validation_options = true
  zone_id                           = data.aws_route53_zone.external.id
  zone_name                         = data.aws_route53_zone.external.name
  ttl                               = "300"
}

resource "aws_route53_record" "metabase_cname_route53_record" {
  zone_id = data.aws_route53_zone.external.id
  name    = var.metabase_domain_name
  type    = "CNAME"
  ttl     = "60"
  records = [module.metabase_alb.lb_dns_name]
}