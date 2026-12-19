# DesktopOpti

Espace de travail Claude Code pour créer un jeu vidéo et le promouvoir.

## Ce qui est installé

- **Claude Code Game Studios** : 49 agents et 78 skills organisés comme un studio
  (direction, design, code, QA, release). Lance `/start` ou dis « make me a game ».
- **Plugins** (déclarés dans `.claude/settings.json`) :
  `gamedev` (82 skills de jeu, 12 moteurs), `unreal-engine-skills-for-claude-code`
  (Epic Games), `playwright` (Microsoft), `humanizer`, `marketing-skills`
  (Corey Haines, 53 skills).
- **Serveurs MCP** (déclarés dans `.mcp.json`) : `godot`, `blender`, `unreal-mcp`.
  Ils pilotent des logiciels installés sur ton ordinateur.
- **Skill `game-tools-setup`** : installation de Terrain3D, Voxel Tools, LimboAI,
  Effekseer, Material Maker, gltfpack, ACE-Step et Audio2Face dans un projet de jeu.

Le détail de chaque outil, ce qui n'a pas été activé (OmniRoute, PlugKit) et
pourquoi, et comment alléger le contexte : [`docs/PLUGINS.md`](docs/PLUGINS.md).

## Démarrer en local

1. Installe [Claude Code](https://code.claude.com/docs/en/setup), Git, Python 3
   et Node.js (sous Windows, Git for Windows fournit le Bash des hooks).
2. Clone ce dépôt et ouvre un terminal à sa racine.
3. Installe les plugins une fois : `bash scripts/install-claude-plugins.sh`.
4. Lance `claude` et accepte les serveurs MCP du projet quand il te le demande
   (ou via `/mcp`).
