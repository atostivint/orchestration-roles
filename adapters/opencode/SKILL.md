---
name: orchestration-roles
description: Applique la structure d'orchestration agnostique (bureau / orchestrateur) sur ce projet OpenCode.
---

# Rôles d'orchestration — adaptateur OpenCode

Lire d'abord `C:\Users\elekt\Projets\orchestration-roles\CONTRACT.md`, puis `roles\bureau.md` ou `roles\orchestrateur.md` selon le rôle demandé. Ne jamais inventer de modèle ni de produit : le contrat est agnostique.

## Vérification d'activation
Lire `.orchestrator/local.json` à la racine du projet. Si absent ou `"enabled": false`, ne rien activer et le dire simplement.

## Spécificités OpenCode (adaptateur uniquement)
- Le rôle bureau correspond à un agent `primary` sélectionné par défaut (`default_agent`).
- Le rôle orchestrateur doit être lançable en enfant : `agents.orchestrator.mode = "all"` dans `opencode.json`. Un agent `primary` pur ne peut pas être lancé par l'outil `subagent`.
- Les delegates utilisent l'outil `subagent` (arrière-plan, `sessionID` pour les reprises) ; un worktree par delegate.
- Ne pas utiliser `.orchestrator/inbox.md` comme board : Kanzo est la source de vérité.
