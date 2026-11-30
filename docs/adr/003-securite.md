# ADR 003 : sécurité de l'API LogiAI

## Décision 1 : où transmettre la clé (en-tête, URL ou corps) ?
- Votre choix : transmettre la clé dans l'en-tête `X-API-Key`.
- Ce que l'autre option ferait perdre :
  - Dans l'URL : la clé apparaîtrait dans les journaux du serveur, l'historique du navigateur et les proxies.
  - Dans le corps JSON : la validation des données se mélangerait avec l'authentification, et certains outils (GET, `/docs`) géreraient moins bien la clé.

## Décision 2 : quelles origines autoriser (CORS) ? Une liste précise ou « * » ?
- Votre choix : une liste précise (`http://localhost:5500` et `http://127.0.0.1:5500`).
- Ce que l'autre option ferait perdre : avec `*`, n'importe quel site pourrait appeler l'API depuis le navigateur d'un utilisateur. La liste précise limite l'appel aux pages prévues ; la clé reste quand même indispensable, car CORS ne protège pas contre `curl`.
