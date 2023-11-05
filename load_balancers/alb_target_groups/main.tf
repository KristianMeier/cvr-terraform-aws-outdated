resource "aws_lb_target_group" "front_end" {
  name     = "dev-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = module.vpc.vpc_id
}

resource "aws_lb_target_group" "backend" {
  name     = "backend-tg"
  port     = 4000
  protocol = "HTTP"
  vpc_id   = module.vpc.vpc_id
}