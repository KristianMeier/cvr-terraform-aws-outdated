# resource "aws_launch_template" "dev_node_lt" {
#   image_id               = "ami-0d4f49135e57daf78"
#   name_prefix            = "dev-node-lt-"
#   instance_type          = "t3.micro"
#   key_name               = module.key_pairs.key_pair_name
#   vpc_security_group_ids = [aws_security_group.mtc_sg.id]
#   user_data              = base64encode(local.user_data_script)

#   block_device_mappings {
#     device_name = "/dev/sda1"
#     ebs {
#       volume_size = 10
#     }
#   }

#   tag_specifications {
#     resource_type = "instance"
#     tags = {
#       Name = "dev-node-asg"
#     }
#   }
# }