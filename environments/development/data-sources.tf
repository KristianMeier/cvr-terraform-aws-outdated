data "aws_ssm_parameter" "aws_access_key" {
  name = "/myapp/aws_access_key_id"
}

data "aws_ssm_parameter" "aws_secret_key" {
  name = "/myapp/aws_secret_access_key"
}