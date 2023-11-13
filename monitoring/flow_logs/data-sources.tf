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
