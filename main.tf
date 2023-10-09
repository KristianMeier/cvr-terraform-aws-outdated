terraform {
  required_version = ">= 0.14.0"

  # CLI driven 
  cloud {
    organization = "krme-org"
    workspaces {
      name = "terraform-cvr"
    }
  }
  required_providers {
    aws = {
      source = "hashicorp/aws"
    }
  }

  # VCS-driven
  # backend "remote" {
  #   hostname     = "app.terraform.io"
  #   organization = "krme-org"

  #   workspaces {
  #     name = "terraform-cvr"
  #   }
  # }
}

provider "aws" {
  region = "eu-north-1"
}

resource "aws_vpc" "mtc_vpc" {
  cidr_block           = "10.123.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "dev"
  }
}

resource "aws_subnet" "mtc_public_subnet" {
  vpc_id                  = aws_vpc.mtc_vpc.id
  cidr_block              = "10.123.1.0/24"
  map_public_ip_on_launch = true
  availability_zone       = "eu-north-1a"

  tags = {
    Name = "dev-public"
  }
}

resource "aws_subnet" "mtc_public_subnet_2" {
  vpc_id                  = aws_vpc.mtc_vpc.id
  cidr_block              = "10.123.2.0/24"
  map_public_ip_on_launch = true
  availability_zone       = "eu-north-1b"

  tags = {
    Name = "dev-public-eu-north-1b"
  }
}

resource "aws_internet_gateway" "mtc_internet_gateway" {
  vpc_id = aws_vpc.mtc_vpc.id

  tags = {
    Name = "dev-igw"
  }
}

resource "aws_route_table" "mtc_public_rt" {
  vpc_id = aws_vpc.mtc_vpc.id

  tags = {
    Name = "dev-public-rt"
  }
}

resource "aws_route" "default_route" {
  route_table_id         = aws_route_table.mtc_public_rt.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.mtc_internet_gateway.id
}

resource "aws_route_table_association" "mtc_public_assoc" {
  subnet_id      = aws_subnet.mtc_public_subnet.id
  route_table_id = aws_route_table.mtc_public_rt.id
}

resource "aws_security_group" "mtc_sg" {
  name        = "dev_sg"
  description = "dev security group"
  vpc_id      = aws_vpc.mtc_vpc.id

  ingress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_key_pair" "dev_key_pair" {
  key_name   = "dev_node_key"
  public_key = var.public_key_content
}

resource "aws_placement_group" "spread_pg" {
  name     = "my-spread-placement-group"
  strategy = "spread"
}

resource "aws_instance" "dev_node" {
  ami                    = "ami-0d4f49135e57daf78"
  instance_type          = "t3.micro"
  key_name               = aws_key_pair.dev_key_pair.key_name
  vpc_security_group_ids = [aws_security_group.mtc_sg.id]
  subnet_id              = aws_subnet.mtc_public_subnet.id
  user_data              = base64encode(local.user_data_script)
  # user_data            = file("scripts/user-data-linux-2.sh")
  iam_instance_profile = aws_iam_instance_profile.ec2_access_profile.name

  root_block_device {
    volume_size = 10
  }

  tags = {
    Name = "dev-node"
  }
}

resource "aws_route53_zone" "kkm_zone" {
  name = "kkm-terraform.com"

  tags = {
    Name = "kkm-terraform-hosted-zone"
  }
}

resource "aws_acm_certificate" "cert" {
  domain_name               = "kkm-terraform.com"
  validation_method         = "DNS"
  subject_alternative_names = ["www.kkm-terraform.com", "info.kkm-terraform.com"]

  tags = {
    Name = "kkm-terraform-cert"
  }

  lifecycle {
    create_before_destroy = true
  }
}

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

resource "aws_route53_record" "kkm_info_A_record" {
  zone_id = aws_route53_zone.kkm_zone.zone_id
  name    = "info.kkm-terraform.com"
  type    = "A"

  alias {
    name                   = aws_lb.alb.dns_name
    zone_id                = aws_lb.alb.zone_id
    evaluate_target_health = true
  }
}

resource "aws_lb" "alb" {
  name                       = "dev-alb"
  internal                   = false
  load_balancer_type         = "application"
  security_groups            = [aws_security_group.mtc_sg.id]
  enable_deletion_protection = false
  subnets                    = [aws_subnet.mtc_public_subnet.id, aws_subnet.mtc_public_subnet_2.id]
  enable_http2               = true
}

resource "aws_lb_listener" "http_to_https_redirect" {
  load_balancer_arn = aws_lb.alb.arn
  port              = "80"
  protocol          = "HTTP"

  default_action {
    type = "redirect"
    redirect {
      port        = "443"
      protocol    = "HTTPS"
      status_code = "HTTP_301"
    }
  }
}

resource "aws_acm_certificate_validation" "cert_validation" {
  certificate_arn = aws_acm_certificate.cert.arn
  validation_record_fqdns = [
    aws_route53_record.cert_validation_1.fqdn,
    aws_route53_record.cert_validation_2.fqdn,
    aws_route53_record.cert_validation_3.fqdn # <- Include the new FQDN here
  ]
  depends_on = [
    aws_route53_record.cert_validation_1,
    aws_route53_record.cert_validation_2,
    aws_route53_record.cert_validation_3 # <- Include the new record dependency here
  ]
}

resource "aws_route53_record" "cert_validation_1" {
  zone_id    = aws_route53_zone.kkm_zone.zone_id
  name       = local.dvo[0].resource_record_name
  type       = local.dvo[0].resource_record_type
  records    = [local.dvo[0].resource_record_value]
  ttl        = 60
  depends_on = [aws_acm_certificate.cert]
}

resource "aws_route53_record" "cert_validation_2" {
  zone_id    = aws_route53_zone.kkm_zone.zone_id
  name       = local.dvo[1].resource_record_name
  type       = local.dvo[1].resource_record_type
  records    = [local.dvo[1].resource_record_value]
  ttl        = 60
  depends_on = [aws_acm_certificate.cert]
}

resource "aws_route53_record" "cert_validation_3" {
  zone_id    = aws_route53_zone.kkm_zone.zone_id
  name       = local.dvo[2].resource_record_name 
  type       = local.dvo[2].resource_record_type
  records    = [local.dvo[2].resource_record_value]
  ttl        = 60
  depends_on = [aws_acm_certificate.cert]
}

resource "aws_lb_listener" "backend_listener_4000" {
  load_balancer_arn = aws_lb.alb.arn
  port              = "4000"
  protocol          = "HTTPS"
  ssl_policy        = "ELBSecurityPolicy-2016-08"
  certificate_arn   = aws_acm_certificate_validation.cert_validation.certificate_arn

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.backend.arn
  }
}

resource "aws_lb_listener" "https_listener_443" {
  load_balancer_arn = aws_lb.alb.arn
  port              = "443"
  protocol          = "HTTPS"
  ssl_policy        = "ELBSecurityPolicy-2016-08"
  certificate_arn   = aws_acm_certificate_validation.cert_validation.certificate_arn

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.front_end.arn
  }
}

resource "aws_lb_target_group" "front_end" {
  name     = "dev-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = aws_vpc.mtc_vpc.id
}

resource "aws_lb_target_group_attachment" "attach_ec2_front_end" {
  target_group_arn = aws_lb_target_group.front_end.arn
  target_id        = aws_instance.dev_node.id
}

resource "aws_lb_target_group" "backend" {
  name     = "backend-tg"
  port     = 4000
  protocol = "HTTP"
  vpc_id   = aws_vpc.mtc_vpc.id
}

resource "aws_lb_target_group_attachment" "attach_ec2_backend" {
  target_group_arn = aws_lb_target_group.backend.arn
  target_id        = aws_instance.dev_node.id
}
