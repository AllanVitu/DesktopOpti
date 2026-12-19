# Plugins, skills et outils installés

Inventaire de tout ce qui figurait sur les 4 captures d'écran, avec ce qui a été
installé dans ce dépôt, ce qui ne pouvait pas l'être et pourquoi.

Légende : ✅ installé et testé · 🧩 intégré au moteur ou documenté dans un skill
(à installer dans ton projet de jeu ou sur ton PC) · ⚠️ volontairement non activé

## Capture 1 : « 10 dépôts GitHub pour ton jeu vidéo »

| # | Outil | Statut | Où / comment |
|---|---|---|---|
| 1 | Godot | 🧩 | Moteur à installer sur ton PC (godotengine.org, version 4.8). Skills Godot du plugin `gamedev`. |
| 2 | godot-mcp | ✅ | Serveur MCP `godot` dans `.mcp.json` (paquet `@coding-solo/godot-mcp`, 14 outils testés). Godot doit être installé ; règle `GODOT_PATH` s'il n'est pas trouvé. |
| 3 | Terrain3D | 🧩 | Addon Godot : skill `game-tools-setup`. |
| 4 | Voxel Tools | 🧩 | Module ou GDExtension Godot : skill `game-tools-setup`. |
| 5 | Jolt Physics | 🧩 | Déjà intégré à Godot (moteur physique 3D par défaut depuis 4.6). |
| 6 | Material Maker | 🧩 | Application à installer : skill `game-tools-setup`. |
| 7 | Effekseer | 🧩 | Addon Godot `EffekseerForGodot4` : skill `game-tools-setup`. |
| 8 | meshoptimizer | 🧩 | Intégré à Godot (génération des LOD) ; CLI `gltfpack` via `npx gltfpack`. |
| 9 | Recast | 🧩 | Intégré à Godot (`NavigationServer3D`, `NavigationAgent3D`). |
| 10 | LimboAI | 🧩 | Addon Godot (arbres de comportement) : skill `game-tools-setup`. |

Ces dix dépôts sont des outils pour le jeu, pas des plugins Claude. Il n'y a pas
encore de projet Godot dans ce dépôt, et les addons sont des binaires propres à
chaque système (Windows, macOS, Linux) : je ne les ai donc pas copiés ici. Quand
tu auras créé ton projet, demande « installe Terrain3D et LimboAI » : le skill
`game-tools-setup` donne à Claude les étapes officielles de chacun.

## Capture 2 : awesome-gamedev-agent-skills

| Outil | Statut | Où / comment |
|---|---|---|
| `gamedev-skills/awesome-gamedev-agent-skills` | ✅ | Plugin `gamedev@awesome-gamedev-agent-skills` : le routeur et les 82 skills (Godot, Unity, Unreal, Phaser, three.js, Bevy, Roblox…, disciplines, genres, workflows). |

## Capture 3 : studio de jeu avec Claude

| # | Outil | Statut | Où / comment |
|---|---|---|---|
| 1 | Claude Code Game Studios | ✅ | Template intégré à la racine : 49 agents, 78 skills, 18 hooks, `CLAUDE.md`, `project.yaml`. Démarre avec `/start` ou « make me a game ». Licence et README d'origine : `docs/claude-code-game-studios/`. |
| 2 | Unreal Engine (plugin officiel) | ✅ | Plugin `unreal-engine-skills-for-claude-code` d'Epic Games (marketplace officiel Anthropic) + serveur MCP `unreal-mcp` sur `http://127.0.0.1:8000/mcp`. Nécessite Unreal Engine 5.8+ avec le plugin « Unreal MCP » activé dans l'éditeur. |
| 3 | Blender MCP | ✅ | Serveur MCP `blender` (paquet `mcp-for-blender`, 13 outils testés), télémétrie désactivée. Nécessite Blender avec l'add-on « MCP for Blender » démarré. |
| 4 | Audio2Face (NVIDIA) | 🧩 | SDK C++ pour GPU NVIDIA (CUDA 12.8+, TensorRT 10.13+) : skill `game-tools-setup`. |
| 5 | ACE-Step | 🧩 | Modèle de musique local (Python + uv, GPU conseillé) : skill `game-tools-setup`. |

La légende de cette capture était coupée après le point 5 : je n'ai installé que
ce qui était visible.

## Capture 4 : 5 plugins Claude Code

| # | Outil | Statut | Où / comment |
|---|---|---|---|
| 1 | Playwright | ✅ | Plugin `playwright@claude-plugins-official` (serveur MCP de Microsoft, 25 outils testés). |
| 2 | OmniRoute | ⚠️ | Non activé, voir ci-dessous. |
| 3 | PlugKit | ⚠️ | Non activé, voir ci-dessous. |
| 4 | Humanizer | ✅ | Plugin `humanizer@humanizer` (blader, v5.0.0). Commande : `/humanizer`. |
| 5 | Skills marketing (Corey Haines) | ✅ | Plugin `marketing-skills@marketingskills` (v2.14.64) : 53 skills, la vidéo en montrait 32 (copywriting, seo-audit, ads, email-sequence, launch, pricing, page-cro…). |

### Pourquoi OmniRoute n'est pas activé

OmniRoute (`diegosouzapw/OmniRoute`) n'est pas un plugin : c'est une passerelle
locale par laquelle passent **toutes** les requêtes de Claude Code pour les
rediriger vers d'autres fournisseurs d'IA. Elle voit donc tous tes prompts, ton
code et tes clés. Elle met aussi en avant des quotas « gratuits » chez des tiers
que les conditions de ces fournisseurs n'autorisent pas forcément, et un article
de sécurité déconseille de l'utiliser. Si tu veux l'essayer quand même, fais-le
sur ton PC, dans tes réglages personnels (jamais dans ce dépôt), après avoir lu
son code et son README.

### Pourquoi PlugKit n'est pas activé

Je n'ai trouvé ni dépôt GitHub, ni documentation officielle joignable depuis le
conteneur. Un seul annuaire tiers donne l'adresse `https://api.plugkit.co/mcp`
(publication sur les réseaux sociaux, avec un compte). Ce serveur aurait accès à
tes comptes sociaux : vérifie l'adresse sur le site officiel de PlugKit avant de
l'ajouter toi-même :

```bash
claude mcp add --transport http plugkit https://api.plugkit.co/mcp
```

## Comment ça marche

- **Plugins** : déclarés dans `.claude/settings.json` (`extraKnownMarketplaces`
  et `enabledPlugins`). Claude Code ne les installe **pas** tout seul : lance une
  fois par clone `bash scripts/install-claude-plugins.sh`, puis ouvre une nouvelle
  session (ou `/reload-plugins`). Dans une session cloud (claude.ai/code), les
  marketplaces du dépôt ne sont pas ajoutées : il faut lancer ce même script dans
  le script de configuration (setup script) de l'environnement cloud.
- **Serveurs MCP** : déclarés dans `.mcp.json`. Claude Code demande ton accord à
  la première utilisation. `godot`, `blender` et `unreal-mcp` pilotent des
  logiciels installés sur ton ordinateur : ils fonctionnent dans une session
  locale (Claude Code sur ton PC, logiciel ouvert), pas dans une session cloud.
- **Claude Code Game Studios** : ses hooks (scripts dans `.claude/hooks/`)
  vérifient les lectures, écritures, commits et push, et son protocole fait
  demander à Claude ton accord avant d'écrire un fichier. Python 3 et Bash sont
  nécessaires (sous Windows : Git for Windows). Le seul accès réseau de ces hooks
  vérifie une fois par jour si une nouvelle version est sortie (désactivable :
  `/project-settings --local updates.check=false`).

## Coût en contexte et comment alléger

Chaque skill activé ajoute sa description au contexte de toutes les sessions :

| Composant | Coût permanent estimé |
|---|---|
| Plugin `gamedev` (83 skills) | ~13 200 tokens |
| Plugin `marketing-skills` (53 skills) | ~7 000 tokens |
| Plugin Unreal (3 skills) | ~430 tokens |
| Plugin `humanizer` | ~240 tokens |
| Game Studios (78 skills, 49 agents) | non mesuré par la CLI (template, pas plugin) |

Pour alléger, désactive ce dont tu ne te sers pas avec `/plugin`, par exemple :

```bash
claude plugin disable marketing-skills@marketingskills --scope project
```

Le marketplace gamedev propose aussi des plugins plus petits à la place de
`gamedev` : `godot`, `game-starter`, `web-engines`, `unreal`, `unity`,
`disciplines`, `genres`, `workflows`.
