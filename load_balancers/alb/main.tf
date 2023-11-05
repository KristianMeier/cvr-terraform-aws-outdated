resource "aws_lb" "alb" {
  name                       = "dev-alb"
  internal                   = false
  load_balancer_type         = "application"
  security_groups            = [aws_security_group.mtc_sg.id]
  enable_deletion_protection = false
  subnets                    = [aws_subnet.mtc_public_subnet.id, aws_subnet.mtc_public_subnet_2.id]
  enable_http2               = true
}