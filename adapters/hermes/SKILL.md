---
name: orchestration-roles
description: Applique la structure d'orchestration agnostique (bureau / orchestrateur) dans Hermes Agent.
---

# Rôles d'orchestration — adaptateur Hermès Agent

Lire d'abord `C:\Users\elekt\Projets\orchestration-roles\CONTRACT.md`, puis `roles\bureau.md` ou `roles\orchestrateur.md` selon le rôle demandé. Ne jamais inventer de modèle ni de produit : le contrat est agnostique.

## Vérification d'activation
Lire `.orchestrator/local.json` à la racine du projet. Si absent ou `"enabled": false`, ne rien activer et le dire simplement.

## Spécificités (adaptateur uniquement)
- Le plugin Kanban expose `orchestrator_profile`, `default_assignee` et `auto_decompose` : c'est le point d'activation du rôle orchestrateur.
- Le rôle bureau peut être un profil d'agent ordinaire : il écrit les tickets Kanzo.
- Les tickets entrants peuvent être poussés vers Sidetone (`ask`) pour les décisions humaines.
- Le board est Kanzo, pas un fichier local.
