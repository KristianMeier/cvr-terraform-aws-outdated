resource "aws_acm_certificate" "cert" {
  domain_name               = "kkm-terraform.com"
  validation_method         = "DNS"
  subject_alternative_names = ["www.kkm-terraform.com"]

  tags = {
    Name = "kkm-terraform-cert"
  }

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_acm_certificate_validation" "cert_validation" {
  certificate_arn = aws_acm_certificate.cert.arn
  validation_record_fqdns = [
    aws_route53_record.cert_validation_1.fqdn,
    aws_route53_record.cert_validation_2.fqdn,
  ]
  depends_on = [
    aws_route53_record.cert_validation_1,
    aws_route53_record.cert_validation_2,
  ]
}