# ADR 005 : packaging de LogiAI

## Décision 1 : pourquoi `>=` dans pyproject.toml et `==` dans requirements.txt ?
- Votre choix : `pyproject.toml` décrit des bornes souples (`>=`) pour que LogiAI s'installe chez un collègue avec des versions compatibles. `requirements.txt` fige les versions exactes (`==` ou versions déjà validées) pour Docker et les déploiements reproductibles.
- Ce que l'autre option ferait perdre :
  - Tout en `==` dans le package : installation plus fragile chez un collègue (conflits inutiles).
  - Tout en `>=` dans Docker : l'image pourrait changer demain et casser l'API.

## Décision 2 : le modèle fait-il partie du package, ou reste-t-il à côté (`models/`) ?
- Votre choix : le modèle reste à côté, dans `models/`, et le package lit `LOGIAI_HOME`.
- Ce que l'autre option ferait perdre : mettre le modèle dans le wheel forcerait à republier le package à chaque réentraînement, et mélangerait le code livrable avec un artefact qui dépend des données.
