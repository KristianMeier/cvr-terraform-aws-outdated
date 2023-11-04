data "aws_ami" "kkm_docker_ami" {
  owners = ["self"]

  filter {
    name   = "image-id"
    values = ["ami-08643f3d47b5e8eca"]
  }
}

data "aws_iam_policy_document" "ec2_assume_role_policy_doc" {
  statement {
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["ec2.amazonaws.com"]
    }
  }
}

data "aws_iam_policy_document" "s3_access_policy_doc" {
  dynamic "statement" {
    for_each = var.s3_buckets

    content {
      actions = [
        "s3:GetObject",
        "s3:PutObject",
        "s3:ListBucket",
        "s3:CreateBucket"
      ]
      resources = ["arn:aws:s3:::${statement.value}/*"]
      effect    = "Allow"
    }
  }
}

data "aws_iam_policy_document" "cloudfront_s3_access_policy_doc" {
  dynamic "statement" {
    for_each = var.s3_buckets

    content {
      sid       = "Grant CloudFront Origin Access Identity OAI permission to read the bucket. ${statement.value}."
      actions   = ["s3:GetObject"]
      resources = ["arn:aws:s3:::${statement.value}/*"]
      effect    = "Allow"
      principals {
        type        = "AWS"
        identifiers = ["arn:aws:iam::cloudfront:user/CloudFront Origin Access Identity E1VR92NO4UKVRF"]
      }
    }
  }
}


data "aws_iam_policy_document" "lambda_assume_role_policy_doc" {
  statement {
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["lambda.amazonaws.com"]
    }
    effect = "Allow"
  }
}



data "aws_iam_policy_document" "vpc_flow_logs_assume_role_policy_doc" {
  statement {
    actions = ["sts:AssumeRole"]
    effect  = "Allow"
  }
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

