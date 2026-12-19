---
name: game-tools-setup
description: "Installs and wires the open-source game tools this repo was set up for: Godot, Jolt Physics, Terrain3D, Voxel Tools, LimboAI, Effekseer, Material Maker, meshoptimizer/gltfpack, Recast navigation, ACE-Step music and NVIDIA Audio2Face. Use when the user asks to add terrain, voxels, behavior trees, VFX, procedural textures, mesh optimization, enemy pathfinding, generated music or lip-sync to a game."
user-invocable: true
---

# Game tools setup

These tools are not Claude plugins: they go into a game project or onto the
user's computer. Most need a desktop with a GPU and the Godot editor, so a cloud
session can write files and project settings but cannot open the editor.

Before installing anything:

1. Find the Godot project (`project.godot`) and read its engine version
   (`config/features` in `project.godot`, or `godot --version`). Each addon
   below only works with the Godot versions its release notes name.
2. Tell the user what will be downloaded and where, and ask before writing into
   `addons/`. Never copy a new addon version over an old folder: delete the old
   `addons/<name>` first (Godot closed), then copy.
3. Download releases only from the GitHub repository named here. Never commit a
   release zip; commit the extracted `addons/<name>` folder only if the user wants
   the addon versioned with the game.

Versions below were checked on 2026-12-19; read the repo's latest release
before installing, they move.

## Built into Godot (nothing to install)

Godot 4.8 (`godotengine/godot`, tag `4.8-stable`) already bundles three of the
tools, in `thirdparty/` and `modules/`:

- **Jolt Physics** (`jrouwe/JoltPhysics`): the 3D physics engine. New 3D
  projects use it by default since 4.6. To set it explicitly, add under
  `[physics]` in `project.godot`: `3d/physics_engine="Jolt Physics"`.
  The API is GodotPhysics' API; joints and some soft-body details differ.
- **Recast** (`recastnavigation/recastnavigation`): bakes the navigation meshes
  of `NavigationServer3D`. Use a `NavigationRegion3D` with a `NavigationMesh`,
  bake it, and move enemies with `NavigationAgent3D`
  (`target_position`, then follow `get_next_path_position()`).
- **meshoptimizer** (`zeux/meshoptimizer`): generates mesh LODs at import
  (Import dock > Meshes > Generate LODs). For files that ship outside Godot,
  such as a three.js game, use gltfpack (below).

## Godot addons

**Terrain3D** (`TokisanGames/Terrain3D`, v1.1.0-stable, MIT): C++ GDExtension,
works with official Godot builds. Install from the Asset Library (search
"Terrain3D" by TokisanGames) or copy `addons/terrain_3d` (and optionally `demo/`)
from the release zip. Enable it in Project Settings > Plugins. Run the editor
from its console executable to see errors. In a scene, add a `Terrain3D` node and
set `Data Directory` to an empty folder; save `Material` and `Assets` as `.tres`.

**LimboAI** (`limbonaut/limboai`, MIT): behavior trees and state machines.
Release 1.9.x needs Godot 4.8+ (1.8.x: 4.6+). The GDExtension edition (Asset
Library or the release zip, copy `addons/limboai`) works with official Godot; the
module edition needs a custom engine build. A project works with either edition.

**Voxel Tools** (`Zylann/godot_voxel`, latest tag v1.7x, MIT): diggable,
editable voxel terrain (blocky or smooth with LOD). Two editions:
- Module: a custom Godot build, released as `Godot 4.x.x + Voxel Tools 1.x.x`
  on the releases page. The user must open the project with that editor and
  export with its templates.
- GDExtension: works with official Godot 4.4.1+, less tested, no FastNoise2.
Ask which edition before installing; the choice changes how the game is exported.

**Effekseer for Godot 4** (`effekseer/EffekseerForGodot4`, latest 1.80.7, MIT):
particle effects (explosions, magic). Copy the `addons` folder of the release zip
into the project, then enable "Effekseer for Godot" in Project Settings >
Plugins. Effects are authored in the separate Effekseer editor
(effekseer.github.io), saved as `.efkefc`, copied into `res://` and played with
an `EffekseerEmitter` node (3D) or `EffekseerEmitter2D`.

## Desktop apps and CLIs

**Material Maker** (`RodZill4/material-maker`, latest 1.8, MIT): node-based
procedural textures and 3D painting, a standalone app built on Godot. Install
from itch.io, Steam, `scoop install material-maker` (extras bucket),
`choco install material-maker` or `brew install material-maker`. Export the PBR
maps (albedo, normal, roughness...) into the project's textures folder.

**gltfpack** (meshoptimizer's CLI, latest v1.3): shrinks glTF/GLB models.
`npx gltfpack -i in.glb -o out.glb` (native binaries from the meshoptimizer
releases are faster and add texture compression). `-cc` compresses further but
the loader then needs `EXT_meshopt_compression` (three.js:
`GLTFLoader.setMeshoptDecoder`). `-si 0.5` simplifies to about half the triangles.
Keep the original file; gltfpack output is lossy.

## AI generation (local GPU)

**ACE-Step 1.5** (`ACE-Step/ACE-Step-1.5`, MIT): text-to-music with lyrics,
runs locally. Python 3.11-3.12 and uv; a CUDA GPU is recommended (the 2B turbo
model runs in under 4 GB of VRAM; XL needs 12 GB+). In its clone: `uv sync`, then
`uv run acestep` (Gradio UI, port 7860) or `uv run acestep-api` (REST API).
Windows and macOS have portable packages linked from its README. Remind the user
to check that generated tracks do not imitate a protected song too closely.

**NVIDIA Audio2Face-3D** (`NVIDIA/Audio2Face-3D-SDK`, SDK MIT, models under
the NVIDIA Open Model License): speech-driven facial animation and emotion.
Needs an NVIDIA GPU, CUDA >=12.8 <13.0 and TensorRT >=10.13 <11.0, on Windows 10/11
or Ubuntu 20.04+, and builds from source. For a game, prefer the Unreal Engine 5
plugin or the Maya plugin (`NVIDIA/Maya-ACE`) NVIDIA publishes alongside it.
Godot has no official integration: bake the animation to blend shapes in
Maya/Blender and import it.

## Claude-side tools already configured in this repo

- MCP `godot` (`@coding-solo/godot-mcp`): launch the editor, run the project,
  read debug output, create scenes. Needs Godot installed; set `GODOT_PATH`
  if it is not found.
- MCP `blender` (`mcp-for-blender`): needs Blender with the "MCP for Blender"
  add-on running its server.
- MCP `unreal-mcp`: the Unreal Editor's own MCP server (UE 5.8+, plugin
  "Unreal MCP"), on http://127.0.0.1:8000/mcp.
