resource "aws_route53_record" "kkm_root_A_record" {
  zone_id = aws_route53_zone.kkm_zone.zone_id
  name    = "kkm-terraform.com"
  type    = "A"

  alias {
    name                   = aws_lb.alb.dns_name
    zone_id                = aws_lb.alb.zone_id
    evaluate_target_health = true
  }
}

resource "aws_route53_record" "kkm_www_A_record" {
  zone_id = aws_route53_zone.kkm_zone.zone_id
  name    = "www.kkm-terraform.com"
  type    = "A"

  alias {
    name                   = aws_lb.alb.dns_name
    zone_id                = aws_lb.alb.zone_id
    evaluate_target_health = true
  }
}

# TODO: Refactor this to a for_each loop
resource "aws_route53_record" "cert_validation_1" {
  zone_id    = aws_route53_zone.kkm_zone.zone_id
  name       = tolist(aws_acm_certificate.cert.domain_validation_options)[0].resource_record_name
  type       = tolist(aws_acm_certificate.cert.domain_validation_options)[0].resource_record_type
  records    = [tolist(aws_acm_certificate.cert.domain_validation_options)[0].resource_record_value]
  ttl        = 60
  depends_on = [aws_acm_certificate.cert]
}

# TODO: Refactor this to a for_each loop
resource "aws_route53_record" "cert_validation_2" {
  zone_id    = aws_route53_zone.kkm_zone.zone_id
  name       = tolist(aws_acm_certificate.cert.domain_validation_options)[1].resource_record_name
  type       = tolist(aws_acm_certificate.cert.domain_validation_options)[1].resource_record_type
  records    = [tolist(aws_acm_certificate.cert.domain_validation_options)[1].resource_record_value]
  ttl        = 60
  depends_on = [aws_acm_certificate.cert]
}