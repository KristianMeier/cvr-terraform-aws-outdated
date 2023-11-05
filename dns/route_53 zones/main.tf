resource "aws_route53_zone" "kkm_zone" {
  name = "kkm-terraform.com"

  tags = {
    Name = "kkm-terraform-hosted-zone"
  }
}