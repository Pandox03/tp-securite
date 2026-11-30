# Étude de conception — LogiAI

## Besoin
*(à compléter plus tard)*

## Données
*(à compléter plus tard)*

## Modèle et métriques
*(à compléter plus tard)*

## Critères d'acceptation
*(à compléter plus tard)*

## Cycle de vie
*(à compléter plus tard)*

## Architecture

```text
[données CSV] ---> [entraînement] ---> [models/model.joblib]
                                              |
                                              v
                                      +----------------+
                                      | package logiai |
                                      |  predict/cli   |
                                      +--------+-------+
                                               |
                     +-------------------------+-------------------------+
                     |                         |                         |
                     v                         v                         v
            [commande logiai-predict]   [API FastAPI /v1]          [tests pytest]
                     |                         |
                     |                         v
                     |                  [conteneur api]
                     |                         |
                     |                         v
                     |                  [Nginx :8080]
                     |                         |
                     |                         +-- page web (web/)
                     |                         +-- proxy /v1 et /health
```

Flux principal :
1. Les données d'entraînement restent dans `data/` ; le modèle entraîné dans `models/`.
2. Le package `logiai` (installé via `pip` / wheel) contient le code Python, pas le modèle.
3. L'API lit le modèle grâce à `LOGIAI_HOME` et expose `/v1/predict` derrière une clé.
4. Nginx sert la page web et relaie les appels vers le conteneur API.
5. La commande `logiai-predict` utilise le même package, hors navigateur.

## Choix technologiques
*(à compléter plus tard)*

## Risques et éthique
*(à compléter plus tard)*

## Limites
*(à compléter plus tard)*
