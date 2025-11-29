FROM docker.n8n.io/n8nio/n8n:latest

# Fix pentru OAuth redirect URL - forțează https
ENV N8N_PROTOCOL=https
ENV N8N_TRUST_PROXY=true

# Aceste variabile vor fi suprascrise de Coolify, dar le setăm ca default
ENV N8N_EDITOR_BASE_URL=https://n8n-v888.nortia.ro
ENV WEBHOOK_URL=https://n8n-v888.nortia.ro
ENV N8N_HOST=n8n-v888.nortia.ro
ENV GENERIC_TIMEZONE=Europe/Bucharest
ENV TZ=Europe/Bucharest
