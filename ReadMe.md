# Certificate

1. Update DNS records under Route 53 > Registered domains > Actions > Edit Name Servers
2. Wait until the certificate is issued
3. The code beneath can run only after the certificate is issued
4. aws_acm_certificate_validation, 2 X aws_lb_listener and the ASG stuff can't run before the certificate is issued

# VCS-driven

The code is in maain-tf for VCS driven. It's in the top of the file.

# Update after destroy -> recreate

1. aws_api_gateway_deployment.deployment.invoke_url: Denne skal ind i About.jsx ift Lambda API: aws_api_gateway_deployment.deployment.invoke_url

2. aws_cloudfront_distribution.s3_distribution.domain_name: Denne skal også ind i About.jsx

# About aws_acm_certificate - validation_method = "DNS"

- This needs to be DNS. Otherwise terraform state show aws_acm_certificate.cert.domain_validation_options is empty
- TIf you validate via email, aws_route53_record no1 and aws_route53_record no2 can't be created since the aws_acm_certificate.cert.domain_validation_options is empty.
