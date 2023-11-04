output "kkm_zone_name_servers" {
  value = aws_route53_zone.kkm_zone.name_servers
}

output "asg_name" {
  value = aws_autoscaling_group.dev_node_asg.name
}







