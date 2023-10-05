#!/bin/bash
# Install git and clone repo
sudo dnf update -y
sudo dnf install git -y
cd /home/ec2-user
sudo mkdir repo && cd repo
git clone https://github.com/KristianMeier/krme-cvr-terraform-aws.git .
cd projects/cvr-ern
udo chown -R ec2-user:ec2-user /home/ec2-user/repo

# Install Node
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.5/install.sh | bash
. ~/.nvm/nvm.sh
nvm install --lts

# Install Docker
sudo dnf update
sudo dnf install docker
sudo systemctl start docker
sudo systemctl enable docker
sudo usermod -a -G docker ec2-user

# Install Docker Compose
sudo curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
sudo chmod +x /usr/local/bin/docker-compose
sudo ln -s /usr/local/bin/docker-compose /usr/bin/docker-compose

# Save log file
sudo cat /var/log/cloud-init-output.log | aws s3 cp - s3://krille-unikt-navn-hihi/log_$(date +%Y%m%d_%H%M%S).txt

# Run Docker Compose
sudo docker-compose up

# Nedenstående virker ikke. Det virker når commands kører manuelt og sequentielt.
aws s3 cp s3://krille-unikt-navn-hihi/id_rsa /home/ec2-user/.ssh/id_rsa
aws s3 cp s3://krille-unikt-navn-hihi/id_rsa.pub /home/ec2-user/.ssh/id_rsa.pub
sudo chmod 600 /home/ec2-user/.ssh/id_rsa
cd /home/ec2-user
sudo mkdir repo-priv && cd repo

GIT_SSH_COMMAND="ssh -o StrictHostKeyChecking=no" git clone git@github.com:KristianMeier/cvr-for-aws-september-static-private.git .
