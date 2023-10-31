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
  value = aws_route53_zone.kkm_zone.name_servers
}

output "asg_name" {
  value = aws_autoscaling_group.dev_node_asg.name
}


