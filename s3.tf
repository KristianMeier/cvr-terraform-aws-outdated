module "cloudfront_bucket" {
  source            = "./s3_module"
  bucket_name       = "kkm-terraform-cloudfront-bucket"
  create_cloudfront = true
}

module "logs" {
  source      = "./s3_module"
  bucket_name = "kkm-terraform-logs-bucket"
}

resource "aws_s3_bucket" "my_bucket" {
  bucket = "krille-unikt-navn-hihi"

  # User Data writes a log to this bucket
  depends_on = [aws_autoscaling_group.dev_node_asg]
}












# Put terraform.png in bucket

# Rember to find a solution to the "_module that i used to avoid the error message"

# maybe my modules should use it's own data sources? Måske er det name eller også er det resource name, som som ikke må være identisk.check "name"




