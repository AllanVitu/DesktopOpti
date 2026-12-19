#!/usr/bin/env bash
# Installs the Claude Code plugins this project declares in .claude/settings.json.
# Claude Code does not install project plugins by itself: run this once per clone,
# from anywhere. Safe to run again (already-installed plugins are kept).
set -u
cd "$(dirname "$0")/.." || exit 1
command -v claude >/dev/null 2>&1 || { echo "claude CLI not found: install Claude Code first" >&2; exit 1; }

marketplaces=(
  gamedev-skills/awesome-gamedev-agent-skills
  blader/humanizer
  coreyhaines31/marketingskills
  anthropics/claude-plugins-official
)
plugins=(
  gamedev@awesome-gamedev-agent-skills
  humanizer@humanizer
  marketing-skills@marketingskills
  playwright@claude-plugins-official
  unreal-engine-skills-for-claude-code@claude-plugins-official
)

failed=0
for m in "${marketplaces[@]}"; do
  claude plugin marketplace add "$m" --scope project >/dev/null 2>&1 \
    || claude plugin marketplace update "${m#*/}" >/dev/null 2>&1 \
    || { echo "marketplace FAILED: $m" >&2; failed=1; }
done
for p in "${plugins[@]}"; do
  if claude plugin install "$p" --scope project >/dev/null 2>&1; then
    echo "installed: $p"
  else
    echo "plugin FAILED: $p" >&2; failed=1
  fi
done
[ "$failed" = 0 ] && echo "All plugins installed. Start a new session or run /reload-plugins."
exit "$failed"
