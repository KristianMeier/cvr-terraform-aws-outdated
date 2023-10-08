output "aws-s3-bucket_my-bucket_arn" {
  value = aws_s3_bucket.my_bucket.arn
}

output "aws-instance_dev-node_public_ip" {
  value = aws_instance.dev_node.public_ip
}

output "cloudfront_distribution_domain_name" {
  value = aws_cloudfront_distribution.s3_distribution.domain_name
}

output "api_url" {
  value = "${aws_api_gateway_deployment.deployment.invoke_url}/"
}

output "kkm_zone_name_servers" {
  description = "The Name Servers for the kkm-terraform.com Route53 hosted zone"
  value       = aws_route53_zone.kkm_zone.name_servers
}

output "cert_validation_1_cname" {
  description = "The CNAME record name for the first certificate validation"
  value       = aws_route53_record.cert_validation_1.name
}

output "cert_validation_1_value" {
  description = "The CNAME record value for the first certificate validation"
  value       = join("", aws_route53_record.cert_validation_1.records)
}

output "cert_validation_2_cname" {
  description = "The CNAME record name for the second certificate validation"
  value       = aws_route53_record.cert_validation_2.name
}

output "cert_validation_2_value" {
  description = "The CNAME record value for the second certificate validation"
  value       = join("", aws_route53_record.cert_validation_2.records)
}


