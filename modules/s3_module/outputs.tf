output "s3_bucket_arn" {
  description = "The ARN of the S3 bucket"
  value       = aws_s3_bucket.my_bucket.arn
}

output "s3_bucket_id" {
  description = "The ID of the S3 bucket"
  value       = aws_s3_bucket.my_bucket.bucket
}

# Også inkluder dette i locals
output "cloudfront_domain_name" {
  value       = var.create_cloudfront ? aws_cloudfront_distribution.s3_distribution[0].domain_name : ""
  description = "The domain name of the CloudFront distribution"
}


