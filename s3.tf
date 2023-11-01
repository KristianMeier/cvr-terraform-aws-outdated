module "cloudfront_bucket" {
  source            = "./s3_module"
  bucket_name       = "kkm-terraform-cloudfront-bucket"
  create_cloudfront = true
}

module "logs" {
  source      = "./s3_module"
  bucket_name = "kkm-terraform-logs-bucket"
}

# Reference module.module_name.output_name

# Put terraform.png in


