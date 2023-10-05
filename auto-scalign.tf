# resource "aws_launch_template" "dev_node_lt" {
#   name_prefix   = "dev-node-lt-"
#   image_id      = "ami-0d4f49135e57daf78"
#   instance_type = "t3.micro"
#   key_name      = aws_key_pair.dev_key_pair.key_name

#   vpc_security_group_ids = [aws_security_group.mtc_sg.id]

#   user_data = base64encode(file("../scripts/user-data-linux-2.sh"))

#   iam_instance_profile {
#     name = aws_iam_instance_profile.ec2_access_profile.name
#   }

#   block_device_mappings {
#     device_name = "/dev/sda1"
#     ebs {
#       volume_size = 10
#     }
#   }

#   tag_specifications {
#     resource_type = "instance"
#     tags = {
#       Name = "dev-node"
#     }
#   }
# }

# resource "aws_autoscaling_group" "dev_node_asg" {
#   name = "dev-asg"
#   launch_template {
#     id      = aws_launch_template.dev_node_lt.id
#     version = "$Latest"
#   }

#   desired_capacity    = 2
#   min_size            = 2
#   max_size            = 3
#   vpc_zone_identifier = [aws_subnet.mtc_public_subnet.id, aws_subnet.mtc_public_subnet_2.id]
#   target_group_arns   = [aws_lb_target_group.front_end.arn]
#   health_check_type   = "EC2"
# }

# resource "aws_autoscaling_policy" "dev_node_scale_up" {
#   name                   = "scale-up"
#   scaling_adjustment     = 1
#   adjustment_type        = "ChangeInCapacity"
#   cooldown               = 300
#   autoscaling_group_name = aws_autoscaling_group.dev_node_asg.name
# }

# resource "aws_cloudwatch_metric_alarm" "cpu_high" {
#   alarm_name          = "cpu-usage-high"
#   comparison_operator = "GreaterThanThreshold"
#   evaluation_periods  = "2"
#   metric_name         = "CPUUtilization"
#   namespace           = "AWS/EC2"
#   period              = "300"
#   statistic           = "Average"
#   threshold           = "70"
#   alarm_description   = "This metric triggers when CPU usage is above 70% for 10 minutes"

#   dimensions = {
#     AutoScalingGroupName = aws_autoscaling_group.dev_node_asg.name
#   }

#   alarm_actions = [aws_autoscaling_policy.dev_node_scale_up.arn]
# }

# resource "aws_autoscaling_policy" "dev_node_scale_down" {
#   name                   = "scale-down"
#   scaling_adjustment     = -1
#   adjustment_type        = "ChangeInCapacity"
#   cooldown               = 300
#   autoscaling_group_name = aws_autoscaling_group.dev_node_asg.name
# }

# resource "aws_cloudwatch_metric_alarm" "cpu_low" {
#   alarm_name          = "cpu-usage-low"
#   comparison_operator = "LessThanThreshold"
#   evaluation_periods  = "2"
#   metric_name         = "CPUUtilization"
#   namespace           = "AWS/EC2"
#   period              = "300"
#   statistic           = "Average"
#   threshold           = "40"
#   alarm_description   = "This metric triggers when CPU usage is below 40% for 10 minutes"

#   dimensions = {
#     AutoScalingGroupName = aws_autoscaling_group.dev_node_asg.name
#   }

#   alarm_actions = [aws_autoscaling_policy.dev_node_scale_down.arn]
# }

