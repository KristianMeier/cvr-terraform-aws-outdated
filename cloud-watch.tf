# resource "aws_sns_topic" "cpu_alarm_topic" {
#   name = "cpu-alarm-topic"
# }

# resource "aws_sns_topic_subscription" "email_subscription" {
#   topic_arn = aws_sns_topic.cpu_alarm_topic.arn
#   protocol  = "email"
#   endpoint  = "kristiankassoemeier@gmail.com"
# }

# resource "aws_cloudwatch_metric_alarm" "ec2_high_cpu" {
#   alarm_name          = "ec2-high-cpu"
#   comparison_operator = "GreaterThanThreshold"
#   evaluation_periods  = "2"
#   metric_name         = "CPUUtilization"
#   namespace           = "AWS/EC2"
#   period              = "300"
#   statistic           = "Average"
#   threshold           = "85"
#   alarm_description   = "This metric checks EC2 instances for high CPU usage"
#   alarm_actions       = [aws_sns_topic.cpu_alarm_topic.arn]
#   depends_on          = [aws_instance.dev_node]

#   dimensions = {
#     InstanceId = aws_instance.dev_node.id
#   }
# }
