# Compte rendu : faire de LogiAI un package (Atelier 6)

**Noms :** ............................  **Groupe :** ........

## Étape 1 — Constater le problème
- Avant installation : `import logiai` marche dans le dossier du projet, et échoue (`ModuleNotFoundError`) depuis le dossier parent.
- Phrase : « pour utiliser LogiAI, mon collègue doit installer le package (pip install du wheel ou `pip install -e .`), il ne peut pas se contenter de copier le dossier au hasard. »

## Étape 4 — Commande `logiai-predict` et pluie de 500 mm
- `logiai-predict` affiche une probabilité (et ALERTE si besoin).
- Avec `pluie_mm: 500` dans une copie de `livraison.json` :
  - la **commande** calcule quand même une prédiction (pas de validation Pydantic) ;
  - l'**API** répond **422** (schéma `Livraison` : `pluie_mm` max 100).
- Pourquoi : le CLI appelle directement le modèle ; l'API valide d'abord le contrat.

## Étape 5 — Wheel et collègue
- Premier lancement sans `LOGIAI_HOME` : échec, modèle introuvable (`models/model.joblib` absent du wheel / du dossier courant).
- Deuxième lancement avec `LOGIAI_HOME=<projet>` : prédiction affichée.
- Le wheel contient `logiai/` ; pas `models/`, `data/`, `tests/`, ni `.env`.

## Étape 6 — Docker
- Après `docker compose up -d --build` :
  - l'API est healthy ;
  - sans clé : 401 ; avec clé : 200 ;
  - `import logiai; print(logiai.__file__)` pointe vers `/usr/local/lib/python3.12/site-packages/logiai/__init__.py` ;
  - `/app` contient `data`, `models`, `web`, `requirements.txt`, mais pas le dossier source `logiai/`.

## Lien de la pull request
https://github.com/Pandox03/tp-securite/pull/1
*(mettre à jour après ouverture de la PR sur la branche `tp6`)*
