variable "app" {
  description = "Name of the application"
  type        = string
  default     = "care"
}

variable "aws_account_id" {
  description = "Account ID of the deployed AWS account."
  type        = string
}

variable "aws_region" {
  default     = "ap-south-1"
  description = "Region in which resources are deployed."
}

variable "environment" {
  description = "Name of the environment."
  type        = string
  default     = "dev"
}

variable "zone_name" {
  description = "Domain name assigned to the environment"
  type        = string
}

variable "cdn_domain_name" {
  description = "Domain name assigned to the CDN"
  type        = string
}

variable "backend_domain_name" {
  description = "Domain name assigned to the Backend"
  type        = string
}

variable "metabase_domain_name" {
  description = "Domain name assigned to Metabase"
  type        = string
}

variable "cache_instance_type" {
  description = "Cache Instance Type for ElastiCache"
  type        = string
  default     = "cache.t4g.micro"
}

variable "rds_cluster_size" {
  description = "No of Postgres Aurora instances"
  type        = number
  default     = 1
}

variable "rds_aurora_instance_class" {
  description = "Instance Type for Aurora Postgresql"
  type        = string
  default     = "db.t4g.medium"
}

variable "landing_zone_name" {
  description = "Route 53 Zone for the landing page"
  type        = string
}

variable "landing_dns_name" {
  description = "DNS Entry for landing page"
  type        = string
  default     = "db.t4g.medium"
}

variable "facility_cdn_name" {
  description = "DNS for the facility CDN"
  type        = string
}

variable "create_terminology_server" {
  description = "Should the terminology server be created?"
  type        = bool
  default     = true
}

variable "alternate_terminology_server_url" {
  description = "Alternate terminology server URL to be used"
  type        = string
  default     = ""
}

variable "use_sms" {
  description = "Enable SMS Services"
  type        = string
  default     = "true"
}


variable "metabase_deployment_url" {
  description = "Deployment URL for Metabase"
  type        = string
  default     = ""
}


variable "metabase_signing_secret" {
  description = "Signing Secret for Metabase JWT"
  type        = string
  default     = ""
  sensitive   = true
}

variable "additional_plug_configs" {
  description = "Additional Care Plug Configs"
  type        = string
  default     = "{}"
}