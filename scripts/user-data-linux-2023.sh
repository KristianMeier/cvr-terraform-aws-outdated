# #!/bin/bash
# # Install git and clone repo
# sudo dnf update -y
# sudo dnf install git -y
# cd /home/ec2-user
# sudo mkdir repo && cd repo
# chmod -R 777 .
# git clone https://github.com/KristianMeier/cvr-dockerized.git .

# # copy terraform.png to bucket
# aws s3 cp /home/ec2-user/repo/frontend/public/terraform.png s3://krille-unikt-navn-hihi/terraform.png

# # Install Docker
# sudo dnf update
# sudo dnf install docker
# sudo systemctl start docker
# sudo systemctl enable docker
# sudo usermod -a -G docker ec2-user

# # Install Docker Compose
# sudo curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
# sudo chmod +x /usr/local/bin/docker-compose
# sudo ln -s /usr/local/bin/docker-compose /usr/bin/docker-compose

# # Save log file
# sudo cat /var/log/cloud-init-output.log | aws s3 cp - s3://krille-unikt-navn-hihi/log_$(date +%Y%m%d_%H%M%S).txt

# # Run Docker Compose
# sudo docker-compose up