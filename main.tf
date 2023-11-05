terraform {
  required_version = ">= 0.14.0"

  cloud {
    organization = "krme-org"
    workspaces {
      name = "terraform-cvr"
    }
  }

  required_providers {
    aws = {
      source = "hashicorp/aws"
    }
  }
}

provider "aws" {
  region = "eu-north-1"
}

### Modules
module "api_gateway" {
  source = "./networking/api_gateway"
}

module "lambda" {
  source                    = "./compute/lambda"
  api_gateway_execution_arn = module.api_gateway.execution_arn
}

module "cloudfront_bucket" {
  source            = "./storage/s3"
  bucket_name       = "kkm-terraform-cloudfront-bucket"
  create_cloudfront = true
}

module "logs_bucket" {
  source      = "./storage/s3"
  bucket_name = "kkm-terraform-logs-bucket"
}

module "dynamo_db" {
  source = "./database/dynamo_db"
}

module "vpc" {
  source = "./networking/vpc"
}

module "key_pair" {
  source = "./security/key_pairs"
}






