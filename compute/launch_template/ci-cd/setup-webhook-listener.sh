#!/bin/bash
sudo yum update -y
sudo yum install python3 -y
sudo mv /path/to/your/webhook_listener.py /usr/local/bin/webhook_listener.py
sudo chown your_user:your_user_group /usr/local/bin/webhook_listener.py
sudo chmod 755 /usr/local/bin/webhook_listener.py
sudo pip install flask gunicorn # Add other packages as necessary

sudo chmod 644 /etc/systemd/system/webhook_listener.service
sudo systemctl daemon-reload
sudo systemctl enable webhook_listener.service
sudo systemctl start webhook_listener.service




hej = 
cat <<'EOT' >/usr/local/bin/webhook_listener.py
              #! /usr/bin/env python3
              from flask import Flask, request
              import subprocess

              app = Flask(__name__)

              @app.route('/webhook', methods=['POST'])
              def webhook():
                  payload = request.json
                  # You can add security checks here to verify the payload.
                  # Pull the latest code from the repo and restart the Docker containers
                  subprocess.call(['git', 'pull'])
                  subprocess.call(['docker-compose', 'down'])
                  subprocess.call(['docker-compose', 'up', '-d'])
                  return 'Updated Docker containers', 200

              if __name__ == '__main__':
                  app.run(host='0.0.0.0', port=5000)