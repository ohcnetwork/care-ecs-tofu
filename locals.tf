locals {
  required_tags = {
    Terraform   = "true"
    Environment = var.environment
    Project     = "care"
  }
  azs   = ["ap-south-1a", "ap-south-1b"]
  tags  = local.required_tags
  image = "ghcr.io/keralacare/care:latest-7"
}