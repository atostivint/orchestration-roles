# Orchestration roles — structure agnostique

Dépôt canonique de la structure d'orchestration. **Aucun plugin, aucun modèle imposé** : deux rôles, un protocole, des adaptateurs par harnais.

## La structure

```
Humain → Bureau (session durable) → Kanzo (tickets)
                                      ↓
                              Orchestrateur (session durable, silencieuse)
                                      ↓
                     worktrees / delegates + reviewers appariés
                                      ↓
        Kanzo (commentaires, statuts) + Sidetone (décisions, PRs prêtes, blocages)
```

- **Bureau** : traduit l'intention humaine en tickets atomiques. Ne code pas, ne commit pas, ne parle pas à l'orchestrateur en direct.
- **Orchestrateur** : consomme les tickets, délègue en worktrees, vérifie, absorbe le bruit. Ne remonte que décisions / PRs prêtes / blocages.
- **Kanzo** est le protocole entre les deux rôles (ticket = entrée, commentaire = sortie).
- **Sidetone** est le canal d'exception : `ask` pour les décisions, `notify` pour PRs prêtes et blocages.

## Invariant / variables

Invariant : rôles, flux descendant/montant, silence par défaut, offload des questions, isolation en worktrees, critique apparié.
Variables : harnais, modèle, outil de ticketing, canal de décision.

## Contenu

| Fichier | Rôle |
|---|---|
| `CONTRACT.md` | architecture, protocoles Kanzo/Sidetone, règle d'économie |
| `roles/bureau.md` | contrat complet du rôle bureau |
| `roles/orchestrateur.md` | contrat complet du rôle orchestrateur |
| `adapters/opencode/` | skill + extrait de config agents pour OpenCode |
| `adapters/agents/` | skill partagée Vibe / Antigravity |
| `adapters/hermes/` | skill Hermès (+ profils Kanban) |
| `scripts/install.ps1` | installe les skills globalement, de façon idempotente |
| `scripts/activate-project.ps1` | active ou désactive la structure sur un projet |

## Installation (une fois par machine)

```powershell
pwsh -File scripts/install.ps1
```

Installe `orchestration-roles` dans `~/.config/opencode/skills`, `~/.agents/skills` et `~/.hermes/skills`. Les fichiers existants sont sauvegardés avant remplacement. `-DryRun` pour prévisualiser, `-Harness OpenCode` pour limiter.

## Activation sur un projet (une commande)

```powershell
pwsh -File scripts/activate-project.ps1 -Project C:\Users\elekt\Projets\mon-projet
```

Crée `.orchestrator/local.json` (non commité) et ajoute `.orchestrator/` au `.gitignore`. `-Off` désactive sans rien supprimer. Le skill lit ce fichier : aucun rôle n'est actif sans lui.

## Ajouter un harnais

Copier un `adapters/<nom>/SKILL.md`, garder le même texte de contrat, changer uniquement le mécanisme de chargement. Aucun modèle ne doit être nommé dans le contrat.

## Publication et activation

Dépôt public : https://github.com/atostivint/orchestration-roles

L'activation est **manuelle** : c'est l'utilisateur qui lance le rôle bureau et le rôle orchestrateur. Aucun démarrage automatique. Dans OpenCode, sélectionner l'agent voulu (`/agent`) ; les deux rôles sont définis dans `agents.bureau` et `agents.orchestrator` (ce dernier en `mode: all` pour pouvoir être lancé comme enfant). Sur un projet, la présence de `.orchestrator/local.json` avec `enabled: true` autorise les skills à agir.
