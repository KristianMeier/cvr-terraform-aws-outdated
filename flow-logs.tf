# resource "aws_iam_role" "vpc_flow_logs_role" {
#   name               = "VPCFlowLogsRole"
#   assume_role_policy = data.aws_iam_policy_document.flow_logs_policy.json
# }

# resource "aws_iam_role_policy" "vpc_flow_logs_policy" {
#   name   = "VPCFlowLogsPolicy"
#   role   = aws_iam_role.vpc_flow_logs_role.id
#   policy = data.aws_iam_policy_document.s3_access_policy.json

# }

# resource "aws_flow_log" "vpc_flow_log" {
#   log_destination      = aws_s3_bucket.my_bucket.arn
#   log_destination_type = "s3"
#   traffic_type         = "ALL"
#   vpc_id               = aws_vpc.mtc_vpc.id

#   # Writes to my_bucket in user_data
#   depends_on = [aws_s3_bucket.my_bucket]
# }
