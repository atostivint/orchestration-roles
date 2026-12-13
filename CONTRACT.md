# Contrat d'architecture

Voir `roles/bureau.md` et `roles/orchestrateur.md` pour les contrats complets. Le présent fichier fixe l'architecture et les protocoles.

## Topologie

Deux sessions durables par projet : le **bureau** (côté humain) et l'**orchestrateur** (isolé, silencieux). Aucun lien direct : Kanzo porte le travail, Sidetone porte les exceptions. Chaque unité de travail est un worktree avec un delegate et son reviewer apparié.

## Protocole Kanzo

- **Ticket** = brief : objectif, périmètre exact, critères d'acceptation, preuve attendue.
- **Commentaire** = livrable ou retour.
- **Statut** = `doing` / `review` / `done`.
- Le board tient sur une page ; jamais de lecture pleine d'un fichier de plus de 150 lignes.
- `.orchestrator/` reste **local** (jamais commité) et ne contient que les règles : `local.json`, `POLICY.md`, `decisions.md`, `lanes.md`. L'ancien `inbox.md` n'est plus le board.

## Protocole Sidetone

- `sidetone ask ... --wait` = décision humaine — la seule interruption.
- `sidetone inbox list --unread` = retours en attente.
- `sidetone notify` = PR prête ou blocage.
- Live Activity = progression optionnelle et silencieuse.

## Règle d'économie

Le silence n'est pas une préférence d'interface : c'est un contrat de routage. L'orchestrateur ne transmet aucun progrès, log ou review au bureau. Il dépose les questions sur Sidetone et les oublie, au lieu de les répéter jusqu'à y renoncer.

## Invariant et variables

- **Invariant** : rôles, flux, silence, offload, isolation, critique apparié.
- **Variables** : harnais, modèle, ticketing, canal de décision.
