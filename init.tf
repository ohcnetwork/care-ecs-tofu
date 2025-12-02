terraform {
  backend "s3" {}

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 4.0"
    }
  }

}

provider "aws" {
  region = var.aws_region
}

provider "aws" { # For Cloudfront resources
  region = "us-east-1"
  alias  = "us-east-1"
}