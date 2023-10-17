# #!/bin/bash
# # Install git and clone repo

# # VIGTiGT. Koden neden for at kopieret over i locals pr. kl. 15.22.

# sudo yum update -y
# sudo yum install git -y
# cd /home/ec2-user
# sudo mkdir repo && cd repo
# chmod -R 777 .
# git clone https://github.com/KristianMeier/cvr-dockerized.git .

# # copy terraform.png to bucket
# aws s3 cp /home/ec2-user/repo/frontend/public/terraform.png s3://krille-unikt-navn-hihi/terraform.png

# # Install Docker
# sudo amazon-linux-extras install docker -y
# sudo service docker start
# sudo systemctl enable docker
# sudo usermod -a -G docker ec2-user

# # Install Docker Compose
# sudo curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
# sudo chmod +x /usr/local/bin/docker-compose
# sudo ln -s /usr/local/bin/docker-compose /usr/bin/docker-compose

# sudo cat /var/log/cloud-init-output.log | aws s3 cp - s3://krille-unikt-navn-hihi/log_$(date +%Y%m%d_%H%M%S).txt

# # Run Docker Compose
# sudo ENV=prod docker-compose up

