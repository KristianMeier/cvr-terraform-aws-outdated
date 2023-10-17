#
# How to run app locally
LAMBDA_ENDPOINT=https://1emnh0zee1.execute-api.eu-north-1.amazonaws.com/test/ CLOUDFRONT_ENDPOINT=https://dkxdco2sxpp8z.cloudfront.net/ docker-compose up
LAMBDA_ENDPOINT=https://1emnh0zee1.execute-api.eu-north-1.amazonaws.com/test/ CLOUDFRONT_ENDPOINT=https://dkxdco2sxpp8z.cloudfront.net/ docker-compose up
# Upload file
scp -i path/to/your/private/key.pem path/to/your/local/file user@public-dns-name:/path/to/destination/directory

# Procedure for VCS-driven workflow
1. Run validate and plan in vscode
2. Make new branch. Push code in vs code
3. Merge PR in git
4. Press apply in terraform cloud

# Create RSA key
ssh-keygen -t rsa -f ~/.ssh/dev_node_key.rsa

# Create PEM key
ssh-keygen -t rsa -m PEM -f ~/.ssh/dev_node_key.pem

# Copy all the bucket to local directory
aws s3 cp s3://krille-unikt-navn-hihi local-directory/ --recursive

# Pull Terraform Cloud State
terraform state pull > local.tfstate

# Pull localstate from cloud
terraform state pull > terraform.tfstate

# Python
python3 -m venv /scripts/python/
source /Users/kristianmeier/Documents/python/bin/activate
pip install boto3
deactivate
rm -rf /scripts/python/

#Check python intepreter
import sys
print(sys.executable)

python3 -m venv /Users/kristianmeier/Documents/app/krme-cvr-terraform-aws/scripts/python/

# new_user_data
terraform taint aws_instance.dev_node && terraform apply -auto-approve

# composer-up
cd /Users/kristianmeier/Documents/app/krme-cvr-terraform-aws && CLOUDFRONT_ENDPOINT=https://dkxdco2sxpp8z.cloudfront.net/ LAMBDA_ENDPOINT=https://1emnh0zee1.execute-api.eu-north-1.amazonaws.com/test/ docker-compose up

# ssh_into_aws_linux
DEV_IP=$(terraform output dev_ip | tr -d '"') \
ssh -i ~/.ssh/mtckey ec2-user@$DEV_IP

[ ! -f /Users/kristianmeier/.ssh/known_hosts ] \|| rm /Users/kristianmeier/.ssh/known_hosts; ssh -i ~/.ssh/dev_node_key.rsa ec2-user@13.50.161.253
[ ! -f /Users/kristianmeier/.ssh/known_hosts ] \|| rm /Users/kristianmeier/.ssh/known_hosts; ssh -i ~/.ssh/dev_node_key.rsa ec2-user@13.48.144.207

# Linux 2023 Install Node
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.5/install.sh | bash
. ~/.nvm/nvm.sh
nvm install --lts

# user_data_log
sudo cat /var/log/cloud-init-output.log
sudo cat /var/log/cloud-init-output.log > /home/ec2-user/log.txt && cd /home/ec2-user
aws s3 cp /home/ec2-user/log.txt s3://krille-unikt-navn-hihi/log.txt
aws s3 cp /home/ec2-user/log.txt s3://krille-unikt-navn-hihi/log_$(date +%Y%m%d_%H%M%S).txt

sed -i '' '45d' /Users/kristianmeier/.ssh/known_hosts
rm /Users/kristianmeier/.ssh/known_hosts
nano /Users/kristianmeier/.ssh/known_hosts

lsof -i
kill -9 <PID>

# Docker
docker rmi $(docker images -q) -f
docker system prune
docker ps -a
ENV=dev docker-compose up
docker-compose down --rmi all -v

# Get into Docker container
docker exec -it <container-id> bash

# SSH ind i private, der ikke virker (kun manuelt)
aws s3 cp s3://krille-unikt-navn-hihi/id_rsa /home/ec2-user/.ssh/id_rsa
aws s3 cp s3://krille-unikt-navn-hihi/id_rsa.pub /home/ec2-user/.ssh/id_rsa.pub
sudo chmod 600 /home/ec2-user/.ssh/id_rsa
GIT_SSH_COMMAND="ssh -o StrictHostKeyChecking=no" git clone git@github.com:KristianMeier/cvr-for-aws-september-static-private.git .

# Nedenstående virker ikke, men køres for at logge. Det virker når commands kører manuelt og sequentielt.
# aws s3 cp s3://krille-unikt-navn-hihi/id_rsa /home/ec2-user/.ssh/id_rsa
# aws s3 cp s3://krille-unikt-navn-hihi/id_rsa.pub /home/ec2-user/.ssh/id_rsa.pub
# sudo chmod 600 /home/ec2-user/.ssh/id_rsa
# cd /home/ec2-user
# sudo mkdir repo_ssh
# cd repo_ssh
# sudo GIT_SSH_COMMAND="ssh -o StrictHostKeyChecking=no" git clone git@github.com:KristianMeier/cvr-for-aws-september-static-private.git .

