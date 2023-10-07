
# resource "aws_iam_role" "vpc_flow_logs_role" {
#   name               = "VPCFlowLogsRole"
#   assume_role_policy = jsonencode(var.vpc_flow_logs_role)
# }

# resource "aws_iam_role_policy" "vpc_flow_logs_policy" {
#   name   = "VPCFlowLogsPolicy"
#   role   = aws_iam_role.vpc_flow_logs_role.id
#   policy = jsonencode(var.s3_access_policy)
# }

# resource "aws_flow_log" "vpc_flow_log" {
#   log_destination      = aws_s3_bucket.my_bucket.arn
#   log_destination_type = "s3"
#   traffic_type         = "ALL"
#   vpc_id               = aws_vpc.mtc_vpc.id

#   # Writes to my_bucket
#   depends_on = [aws_s3_bucket.my_bucket]
# }
