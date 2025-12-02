
resource "aws_cloudfront_response_headers_policy" "cf_response_header" {
  name    = "ohn-${var.environment}-care-ui_cf_response_policy"
  comment = "Response Header policy for OHN UI"

  security_headers_config {

    content_type_options {
      override = true
    }
    frame_options {
      frame_option = "SAMEORIGIN"
      override     = true
    }
    referrer_policy {
      referrer_policy = "strict-origin-when-cross-origin"
      override        = true
    }
    strict_transport_security {
      access_control_max_age_sec = 31622400
      include_subdomains         = true
      preload                    = true
      override                   = true
    }

    xss_protection {
      mode_block = true
      protection = true
      override   = true
    }
  }
}


module "cdn" {
  source  = "cloudposse/cloudfront-s3-cdn/aws"
  version = "0.96.0"

  namespace         = "ohn"
  stage             = var.environment
  name              = "ohn"
  aliases           = [var.cdn_domain_name]
  dns_alias_enabled = true

  parent_zone_id           = data.aws_route53_zone.external.id
  acm_certificate_arn      = module.acm_request_certificate.arn
  minimum_protocol_version = "TLSv1.2_2021"

  depends_on = [module.acm_request_certificate]

  website_enabled             = true
  s3_website_password_enabled = true
  allow_ssl_requests_only     = false

  price_class = "PriceClass_All"

  allowed_methods = ["GET", "HEAD", "OPTIONS"]

  error_document = "index.html"

  response_headers_policy_id = aws_cloudfront_response_headers_policy.cf_response_header.id

  max_ttl     = 86400
  min_ttl     = 86400
  default_ttl = 86400

  cloudfront_access_logging_enabled = false

}


module "landingcdn" {
  source  = "cloudposse/cloudfront-s3-cdn/aws"
  version = "0.96.0"

  namespace         = "ohn"
  stage             = var.environment
  name              = "landing"
  aliases           = [var.landing_dns_name]
  dns_alias_enabled = true

  parent_zone_id           = data.aws_route53_zone.landing_zone.id
  acm_certificate_arn      = module.landing_acm_request_certificate.arn
  minimum_protocol_version = "TLSv1.2_2021"

  depends_on = [module.landing_acm_request_certificate]

  website_enabled             = true
  s3_website_password_enabled = true
  allow_ssl_requests_only     = false

  price_class = "PriceClass_All"

  allowed_methods = ["GET", "HEAD", "OPTIONS"]

  error_document = "index.html"

  response_headers_policy_id = aws_cloudfront_response_headers_policy.cf_response_header.id

  max_ttl     = 86400
  min_ttl     = 86400
  default_ttl = 86400

  cloudfront_access_logging_enabled = false

}

module "facility_cdn" {
  source  = "cloudposse/cloudfront-s3-cdn/aws"
  version = "0.96.0"

  namespace         = "ohn"
  stage             = var.environment
  name              = "facility"
  aliases           = [var.facility_cdn_name]
  dns_alias_enabled = true

  parent_zone_id           = data.aws_route53_zone.external.id
  acm_certificate_arn      = module.facility_cdn_request_certificate.arn
  minimum_protocol_version = "TLSv1.2_2021"

  depends_on = [module.facility_cdn_request_certificate]

  website_enabled             = true
  s3_website_password_enabled = true
  allow_ssl_requests_only     = false

  price_class = "PriceClass_All"

  allowed_methods = ["GET", "HEAD", "OPTIONS"]

  error_document = "index.html"

  response_headers_policy_id = aws_cloudfront_response_headers_policy.cf_response_header.id

  max_ttl     = 86400
  min_ttl     = 86400
  default_ttl = 86400

  cloudfront_access_logging_enabled = false

  cors_allowed_methods = ["GET", "PUT"]
  cors_allowed_origins = ["https://${var.cdn_domain_name}"]

}
