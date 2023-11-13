resource "aws_sns_topic" "dev_cpu_alarm_topic" {
  name         = "dev-cpu-alarm-topic"
  display_name = "Development Environment CPU Alarm Topic"
}

resource "aws_sns_topic_subscription" "cpu_alarm_email_subscription" {
  topic_arn = aws_sns_topic.dev_cpu_alarm_topic.arn
  protocol  = "email"
  endpoint  = var.notification_email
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