from flask import Flask, request
import subprocess

app = Flask(__name__)

@app.route('/webhook', methods=['POST'])
def webhook():
    payload = request.json
    # TODO: Add scurity checks
    
    subprocess.call(['git', 'pull'])
    subprocess.call(['docker-compose', 'down'])
    subprocess.call(['docker-compose', 'up', '-d'])
    return 'Updated Docker containers', 200

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)