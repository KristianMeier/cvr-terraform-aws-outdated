locals {
  dvo                 = tolist(aws_acm_certificate.cert.domain_validation_options)
  cloudfront_endpoint = "https://${aws_cloudfront_distribution.s3_distribution.domain_name}/"
  lambda_endpoint     = "${aws_api_gateway_deployment.deployment.invoke_url}/"

  user_data_script_test = <<-EOT
    #!/bin/bash
    yum update -y
    yum install -y httpd
    systemctl start httpd
    systemctl enable httpd
    echo "<h1>Krilles Lambda Endpoint: <a href="${local.lambda_endpoint}">Link</a></h1>" > /var/www/html/index.html
  EOT

  user_data_script = <<-EOT
    #!/bin/bash
    # These 4 lines is just if it's provisioned via Terraform
    echo "export CLOUDFRONT_ENDPOINT=${local.cloudfront_endpoint}" >> /etc/profile.d/env.sh
    echo "export LAMBDA_ENDPOINT=${local.lambda_endpoint}" >> /etc/profile.d/env.sh
    chmod +x /etc/profile.d/env.sh
    source /etc/profile.d/env.sh
    # These 4 lines is just if it's provisioned via Terraform
    sudo yum update -y
    sudo yum install git -y
    cd /home/ec2-user
    sudo mkdir repo && cd repo
    chmod -R 777 .
    git clone https://github.com/KristianMeier/cvr-terraform-aws.git .
    aws s3 cp /home/ec2-user/repo/frontend/public/terraform.png s3://krille-unikt-navn-hihi/terraform.png
    # Install Docker
    sudo amazon-linux-extras install docker -y
    sudo service docker start
    sudo systemctl enable docker
    sudo usermod -a -G docker ec2-user
    # Install Docker Compose
    sudo curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
    sudo chmod +x /usr/local/bin/docker-compose
    sudo ln -s /usr/local/bin/docker-compose /usr/bin/docker-compose
    sudo cat /var/log/cloud-init-output.log | aws s3 cp - s3://krille-unikt-navn-hihi/log_$(date +%Y%m%d_%H%M%S).txt
    sudo ENV=prod docker-compose up
  EOT

  user_data_script_exp = <<-EOT
    #!/bin/bash
    sudo yum update -y
    sudo yum install git -y
    cd /home/ec2-user
    sudo mkdir repo && cd repo
    sudo chmod -R 777 .
    git clone https://github.com/KristianMeier/expense.nu.git .
    # Install Docker
    sudo amazon-linux-extras install docker -y
    sudo service docker start
    sudo systemctl enable docker
    sudo usermod -a -G docker ec2-user
    # Install Docker Compose
    sudo curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
    sudo chmod +x /usr/local/bin/docker-compose
    sudo ln -s /usr/local/bin/docker-compose /usr/bin/docker-compose
    sudo ENV=prod docker-compose up
  EOT
}
