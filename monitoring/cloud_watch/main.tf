resource "aws_cloudwatch_metric_alarm" "dev_asg_high_cpu" {
  alarm_name                = "dev-asg-high-cpu"
  comparison_operator       = "GreaterThanThreshold"
  evaluation_periods        = "2"
  metric_name               = "CPUUtilization"
  namespace                 = "AWS/EC2"
  period                    = "300"
  statistic                 = "Average"
  threshold                 = "85"
  alarm_description         = "Monitors high CPU usage for EC2 instances in the dev_node_asg Auto Scaling Group"
  alarm_actions             = [aws_sns_topic.dev_cpu_alarm_topic.arn]
  ok_actions                = [aws_sns_topic.dev_cpu_ok_topic.arn]
  insufficient_data_actions = [aws_sns_topic.dev_cpu_insufficient_data_topic.arn]

  dimensions = {
    AutoScalingGroupName = aws_autoscaling_group.dev_node_asg.name
  }
}

resource "aws_cloudwatch_metric_alarm" "cpu_high" {
  alarm_name          = "cpu-usage-high"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = "2"
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = "300"
  statistic           = "Average"
  threshold           = "70"
  alarm_description   = "This metric triggers when CPU usage is above 70% for 10 minutes"

  dimensions = {
    AutoScalingGroupName = aws_autoscaling_group.dev_node_asg.name
  }

  alarm_actions = [aws_autoscaling_policy.dev_node_scale_up.arn]
}

resource "aws_cloudwatch_metric_alarm" "cpu_low" {
  alarm_name          = "cpu-usage-low"
  comparison_operator = "LessThanThreshold"
  evaluation_periods  = "2"
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = "300"
  statistic           = "Average"
  threshold           = "40"
  alarm_description   = "This metric triggers when CPU usage is below 40% for 10 minutes"

  dimensions = {
    AutoScalingGroupName = aws_autoscaling_group.dev_node_asg.name
  }

  alarm_actions = [aws_autoscaling_policy.dev_node_scale_down.arn]
}
  