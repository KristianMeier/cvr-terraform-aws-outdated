# ToDo

- Migrate the code that's commented out (after cert is validated)
- Naming (spørg chat GPT)
- PR fra Chat GPT
- Få autobalncer til at håndterer app.kkm-terraform.com
- Daniel PR

# Certificate

1. Update DNS records under Route 53 > Registered domains > Actions > Edit Name Servers
2. Wait until the certificate is issued
3. The code beneath can run only after the certificate is issued
4. aws_acm_certificate_validation, 2 X aws_lb_listener and the ASG stuff can't run before the certificate is issued
