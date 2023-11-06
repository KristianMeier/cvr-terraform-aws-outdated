locals {
    user_data_app = <<-EOT
    #!/bin/bash

    # Export variables
    echo "export CLOUDFRONT_ENDPOINT=${module.cloudfront_bucket.cloudfront_domain_name}" >> /etc/profile.d/env.sh
    echo "export LAMBDA_ENDPOINT=${module.api_gateway.api_url}" >> /etc/profile.d/env.sh
    chmod +x /etc/profile.d/env.sh
    source /etc/profile.d/env.sh
    
    # Clone repository
    cd /home/ec2-user
    mkdir repo && cd repo
    chmod -R 777 .
    git clone https://${data.aws_ssm_parameter.github_token.value}@github.com/KristianMeier/cvr-dockerized.git .

    # Run app with docker-compose
    ENV=prod docker-compose up
  EOT


  user_data_test = <<-EOT
    #!/bin/bash
    yum update -y
    yum install -y httpd
    systemctl start httpd
    systemctl enable httpd
    echo "<h1><a href="${module.api_gateway.api_url}/">Test Endpoint</a></h1>" > /var/www/html/index.html
    EOT
}