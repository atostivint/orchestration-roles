---
name: orchestration-roles
description: Applique la structure d'orchestration agnostique (bureau / orchestrateur) dans Vibe ou Antigravity.
---

# Rôles d'orchestration — adaptateur Vibe / Antigravity

Lire d'abord `C:\Users\elekt\Projets\orchestration-roles\CONTRACT.md`, puis `roles\bureau.md` ou `roles\orchestrateur.md` selon le rôle demandé. Ne jamais inventer de modèle ni de produit : le contrat est agnostique.

## Vérification d'activation
Lire `.orchestrator/local.json` à la racine du projet. Si absent ou `"enabled": false`, ne rien activer et le dire simplement.

## Spécificités (adaptateur uniquement)
- Vibe est l'orchestrateur et l'intégrateur de `main` : worktrees `vibe/<id>`, revue indépendante, merge `--no-ff` après GO.
- Antigravity porte typiquement le rôle bureau : il écrit les tickets dans Kanzo et ne touche pas au code applicatif.
- Le board est Kanzo, pas `.orchestrator/inbox.md`. Les fichiers `.orchestrator/` restent locaux et ne sont jamais commités.

## Sidetone — règles d'exécution (Vibe / Antigravity)

- Les outils MCP sont préfixés par l'alias du serveur. Essayer `sidetone_notify` et `sidetone_ask` (ou les variantes exposées par le serveur). Si aucun outil Sidetone n'est disponible, **le dire explicitement** au lieu de prétendre avoir notifié.
- Le premier appel peut demander une autorisation OAuth dans le navigateur : attendre l'approbation, ne pas considérer l'outil comme cassé.
- **Preuve obligatoire** : après un `notify` ou un `ask`, coller l'identifiant renvoyé (`anot_...` ou id d'ask) dans le rapport. Un rapport sans identifiant n'est pas une preuve d'envoi.
