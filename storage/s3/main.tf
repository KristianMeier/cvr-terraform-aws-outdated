module "cloudfront_bucket" {
  source            = "../../modules/s3_module"
  bucket_name       = "kkm-terraform-cloudfront-bucket"
  create_cloudfront = true
}

module "logs" {
  source      = "../../modules/s3_module"
  bucket_name = "kkm-terraform-logs-bucket"
}






