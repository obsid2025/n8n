# n8n Custom Image

Imagine Docker custom pentru n8n cu fix pentru OAuth redirect URL (https).

## Problema rezolvată

n8n versiunile recente au un bug unde OAuth redirect URL nu include `https://`, cauzând erori cu Google OAuth:
- "Access blocked: Authorization error"
- "Error 400: invalid_request"

## Soluție

Această imagine setează variabilele de environment corecte:
- `N8N_PROTOCOL=https`
- `N8N_TRUST_PROXY=true`
- `N8N_EDITOR_BASE_URL` cu https://
- `WEBHOOK_URL` cu https://

## Utilizare în Coolify

În Coolify, schimbă imaginea la:
```
ghcr.io/obsid2025/n8n:latest
```

## Build manual

```bash
docker build -t ghcr.io/obsid2025/n8n:latest .
docker push ghcr.io/obsid2025/n8n:latest
```
