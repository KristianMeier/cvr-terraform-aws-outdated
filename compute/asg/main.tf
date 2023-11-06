resource "aws_autoscaling_policy" "dev_node_scale_down" {
  name                   = "scale-down"
  scaling_adjustment     = -1
  adjustment_type        = "ChangeInCapacity"
  cooldown               = 300
  autoscaling_group_name = aws_autoscaling_group.dev_node_asg.name
}

resource "aws_autoscaling_policy" "dev_node_scale_up" {
  name                   = "scale-up"
  scaling_adjustment     = 1
  adjustment_type        = "ChangeInCapacity"
  cooldown               = 300
  autoscaling_group_name = aws_autoscaling_group.dev_node_asg.name
}

resource "aws_autoscaling_group" "dev_node_asg" {
  name                = "dev-asg"
  desired_capacity    = 1
  min_size            = 1
  max_size            = 2
  vpc_zone_identifier = [aws_subnet.mtc_public_subnet.id, aws_subnet.mtc_public_subnet_2.id]
  target_group_arns   = [aws_lb_target_group.backend.arn, aws_lb_target_group.front_end.arn]

  health_check_type         = "ELB"
  health_check_grace_period = 300
  force_delete              = true

  launch_template {
    id      = aws_launch_template.dev_node_lt.id
    version = "$Latest"
  }
}