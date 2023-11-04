resource "aws_sns_topic" "dev_cpu_alarm_topic" {
  name         = "dev-cpu-alarm-topic"
  display_name = "Development Environment CPU Alarm Topic"
}

resource "aws_sns_topic_subscription" "cpu_alarm_email_subscription" {
  topic_arn = aws_sns_topic.dev_cpu_alarm_topic.arn
  protocol  = "email"
  endpoint  = var.notification_email
}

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

resource "aws_sns_topic" "dev_cpu_ok_topic" {
  name = "dev-cpu-ok-topic"
}

resource "aws_sns_topic_subscription" "dev_cpu_ok_email_subscription" {
  topic_arn = aws_sns_topic.dev_cpu_ok_topic.arn
  protocol  = "email"
  endpoint  = var.notification_email
}

resource "aws_sns_topic" "dev_cpu_insufficient_data_topic" {
  name = "dev-cpu-insufficient-data-topic"
}

resource "aws_sns_topic_subscription" "dev_cpu_insufficient_data_email_subscription" {
  topic_arn = aws_sns_topic.dev_cpu_insufficient_data_topic.arn
  protocol  = "email"
  endpoint  = var.notification_email
}
