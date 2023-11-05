
# locals {
#   user_data_script = <<-EOT
#     #!/bin/bash
#     # These 4 lines is just if it's provisioned via Terraform
#     echo "export CLOUDFRONT_ENDPOINT=${module.cloudfront_bucket.cloudfront_domain_name}" >> /etc/profile.d/env.sh
#     echo "export LAMBDA_ENDPOINT=${module.api_gateway.api_url}" >> /etc/profile.d/env.sh
#     chmod +x /etc/profile.d/env.sh
#     source /etc/profile.d/env.sh
#     # These 4 lines is just if it's provisioned via Terraform
#     sudo yum update -y
#     sudo yum install git -y
#     cd /home/ec2-user
#     sudo mkdir repo && cd repo
#     chmod -R 777 .
#     git clone https://github.com/KristianMeier/cvr-terraform-aws.git .
#     # Install Docker
#     sudo amazon-linux-extras install docker -y
#     sudo service docker start
#     sudo systemctl enable docker
#     sudo usermod -a -G docker ec2-user
#     # Install Docker Compose
#     sudo curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
#     sudo chmod +x /usr/local/bin/docker-compose
#     sudo ln -s /usr/local/bin/docker-compose /usr/bin/docker-compose
#     sudo ENV=prod docker-compose up
#   EOT
# }