
data "aws_route53_zone" "external" {
  name = var.zone_name
}


data "aws_route53_zone" "landing_zone" {
  name = var.landing_zone_name
}