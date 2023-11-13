resource "aws_dynamodb_table" "my_table" {
  name           = "cvr_table"
  read_capacity  = 1
  write_capacity = 1
  hash_key       = "id"

  attribute {
    name = "id"
    type = "S"
  }
}

resource "aws_iam_role" "ec2_dynamodb_role" {
  name               = "ec2_dynamodb_access_role"
  assume_role_policy = data.aws_iam_policy_document.assume_role_policy_doc.json
}

resource "aws_iam_policy" "dynamodb_policy" {
  name        = "DynamoDBAccess"
  description = "Policy that allows access to DynamoDB"
  policy      = data.aws_iam_policy_document.dynamodb_policy_doc.json
}

resource "aws_iam_role_policy_attachment" "dynamodb_attachment" {
  role       = aws_iam_role.ec2_dynamodb_role.name
  policy_arn = aws_iam_policy.dynamodb_policy.arn
}

resource "aws_iam_instance_profile" "ec2_profile" {
  name = "ec2_dynamodb_profile"
  role = aws_iam_role.ec2_dynamodb_role.name
}
