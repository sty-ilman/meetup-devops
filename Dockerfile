

# ---- Étape 1 : installer les dépendances ----
# TODO 1 : partir de python en version FIXÉE et variante slim, nommer l'étape « builder »
FROM python:3.12-slim AS builder
WORKDIR /app
# TODO 2 : copier UNIQUEMENT requirements.txt (pourquoi pas tout le code ? -> cache)
COPY requirements.txt .

# TODO 3 : installer les dépendances sans cache pip, dans le préfixe /install
RUN pip install -r requirements.txt --no-cache-dir --prefix=/install

# ---- Étape 2 : image d'exécution ----
# TODO 4 : repartir de la même image de base
FROM python:3.12-slim
WORKDIR /app
# TODO 5 : récupérer /install depuis l'étape builder vers /usr/local
COPY --from=builder /install /usr/local

# TODO 6 : copier le dossier app/
COPY app/ ./app/

# TODO 7 : créer un utilisateur non-root « appuser » et l'utiliser
RUN useradd appuser
USER appuser

EXPOSE 8000
# TODO 8 : lancer gunicorn sur 0.0.0.0:8000 avec l'objet app.main:app (forme JSON !)
CMD ["gunicorn", "-b", "0.0.0.0:8000", "app.main:app" ]