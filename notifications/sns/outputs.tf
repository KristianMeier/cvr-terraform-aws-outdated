output "dev_cpu_alarm_topic" {
  value = aws_sns_topic.dev_cpu_alarm_topic
}

output "cpu_alarm_email_subscription" {
  value = aws_sns_topic_subscription.cpu_alarm_email_subscription
}

output "dev_cpu_ok_topic" {
  value = aws_sns_topic.dev_cpu_ok_topic
}

output "dev_cpu_ok_email_subscription" {
  value = aws_sns_topic_subscription.dev_cpu_ok_email_subscription
}

output "dev_cpu_insufficient_data_topic" {
  value = aws_sns_topic.dev_cpu_insufficient_data_topic
}

output "dev_cpu_insufficient_data_email_subscription" {
  value = aws_sns_topic_subscription.dev_cpu_insufficient_data_email_subscription
}