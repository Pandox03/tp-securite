# LogiAI — Atelier 6 : package Python

API de prédiction de retard de livraison, packagée pour être installée avec `pip` et déployée dans Docker.

## Installation

```bat
python -m venv .venv
.venv\Scripts\Activate.ps1
pip install -e ".[api,dev]"
copy .env.example .env
python -m logiai.dataset
python -m logiai.train
python -m pytest
```

## Commande terminal

```bat
logiai-predict livraison.json
```

## API locale

```bat
python -m uvicorn logiai.api.main:app --reload
python -m http.server 5500 --directory web
```

## Docker

```bat
docker compose up -d --build
```

Ouvrir http://localhost:8080

## Packaging

```bat
pip install build
python -m build
```

Le wheel est dans `dist/`. Le modèle n'y est pas inclus : utiliser `LOGIAI_HOME`.
