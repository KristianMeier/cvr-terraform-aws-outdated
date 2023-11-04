output "cloudfront_domain" {
  description = "The domain name of the CloudFront distribution from the module"
  value       = module.cloudfront_bucket.cloudfront_distribution_domain_name
}