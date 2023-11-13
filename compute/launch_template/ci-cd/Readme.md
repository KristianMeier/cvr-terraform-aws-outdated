# Ikke færdigt

### Opsætning af GitHub Webhook:

1. Gå til dit GitHub-repositorium og naviger til "Indstillinger" > "Webhooks".
2. Klik på "Tilføj webhook".
3. Indstil "Payload URL" til at pege på din EC2-instans med en specifik port og sti (http://din-ec2-offentlige-ip:port/webhook).
4. Vælg "application/json" som indholdstype.
5. Vælg "Kun push-hændelsen".
6. Sørg for at "Aktiv" afkrydsningsfeltet er valgt, og tilføj webhooket.

### Kør setup-webhook-listener.sh script

- Det er kræver brug af remote-exec, hvis dette skal afvikles automatisk i Terraform (se eksempel neden for). Derfor settes CI/CD bare auotmatisk på.
- Til at starte med, kan det bare uploadet det blot manuelt manuelt.
- Efter det er uploadet, så lav det Executable: `chmod +x setup_webhook_listener.sh`
- Kør scriptet `./setup_webhook_listener.sh`

```

```
