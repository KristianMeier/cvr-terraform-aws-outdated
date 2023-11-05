resource "aws_iam_role" "vpc_flow_logs_role" {
  name               = "VPCFlowLogsRole"
  assume_role_policy = data.aws_iam_policy_document.vpc_flow_logs_service_assume_role_policy_doc.json
}

data "aws_iam_policy_document" "vpc_flow_logs_service_assume_role_policy_doc" {
  statement {
    actions = ["sts:AssumeRole"]
    effect  = "Allow"
    principals {
      type        = "Service"
      identifiers = ["vpc-flow-logs.amazonaws.com"]
    }
  }
}

data "aws_iam_policy_document" "vpc_flow_logs_s3_access_policy_doc" {
  statement {
    actions = [
      "s3:GetObject",
      "s3:PutObject",
      "s3:ListBucket"
    ]
    resources = [
      "${module.logs_bucket.s3_bucket_arn}",
      "${module.logs_bucket.s3_bucket_arn}/*"
    ]
    effect = "Allow"
  }
}

resource "aws_iam_policy" "vpc_flow_logs_policy" {
  name   = "VPCFlowLogs_S3AccessPolicy"
  policy = data.aws_iam_policy_document.vpc_flow_logs_s3_access_policy_doc.json
}

resource "aws_iam_role_policy_attachment" "vpc_flow_logs_policy_attach" {
  role       = aws_iam_role.vpc_flow_logs_role.name
  policy_arn = aws_iam_policy.vpc_flow_logs_policy.arn
}

resource "aws_flow_log" "vpc_all_traffic_flow_log" {
  log_destination      = module.logs_bucket.s3_bucket_arn
  log_destination_type = "s3"
  traffic_type         = "ALL"
  vpc_id               = aws_vpc.mtc_vpc.id
  iam_role_arn         = aws_iam_role.vpc_flow_logs_role.arn

  depends_on = [aws_iam_role_policy_attachment.vpc_flow_logs_policy_attach]
}
