output "api_gateway_url" {
  value       = module.api_gateway.api_url
  description = "The URL endpoint for the API Gateway"
}

output "cloudfront_distribution_domain_name" {
  value = module.cloudfront_bucket.cloudfront_domain_name
}
