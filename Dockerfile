FROM python:3.14-slim

WORKDIR /app

# Dépendances d'abord (mises en cache par Docker)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Le modèle entraîné + le code de l'API (même arborescence qu'en local)
COPY ml/modele ./ml/modele
COPY api ./api

WORKDIR /app/api
EXPOSE 8000

CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000", "--proxy-headers", "--forwarded-allow-ips", "*"]
