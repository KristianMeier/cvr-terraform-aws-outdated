

output vpc_flow_logs_role {
    value = aws_iam_role.vpc_flow_logs_role
}

output vpc_flow_logs_policy {
    value = aws_iam_policy.vpc_flow_logs_policy
}

output vpc_all_traffic_flow_log {
    value = aws_flow_log.vpc_all_traffic_flow_log
}
