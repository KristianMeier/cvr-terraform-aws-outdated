# IAM Role and Policy remains unchanged
resource "aws_iam_role" "vpc_flow_logs_role" {
  name               = "VPCFlowLogsRole"
  assume_role_policy = data.aws_iam_policy_document.vpc_flow_logs_service_assume_role_policy_doc.json
}

resource "aws_iam_role_policy" "vpc_flow_logs_assume_role_policy_doc" {
  name   = "VPC_FlowLogs_S3AccessPolicy"
  role   = aws_iam_role.vpc_flow_logs_role.id
  policy = data.aws_iam_policy_document.s3_access_policy_doc.json
}

# Adjusted aws_flow_log resource
resource "aws_flow_log" "vpc_all_traffic_flow_log" {
  log_destination      = module.logs.s3_bucket_arn # Referencing the output from the logs module
  log_destination_type = "s3"
  traffic_type         = "ALL"
  vpc_id               = aws_vpc.mtc_vpc.id

  # Writes to the bucket, so must be created after
  depends_on = [module.logs]
}
