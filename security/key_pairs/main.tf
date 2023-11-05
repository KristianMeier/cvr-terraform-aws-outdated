# resource "aws_key_pair" "dev_key_pair" {
#   key_name   = "dev_node_key"
#   public_key = data.aws_ssm_parameter.public_key.value
# }