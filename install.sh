#!/usr/bin/env bash
# Install every skill for every agent on this machine, with no Node needed.
#
#   curl -fsSL https://raw.githubusercontent.com/wednesday-solutions/alfred/main/install.sh | bash
#   bash install.sh             install or update
#   bash install.sh --uninstall remove the links this script made
#
# It keeps one copy in ~/.alfred (git pull to update) and links each skill into the skills folder of
# every agent it finds: Claude Code, Codex, Cursor, Gemini CLI, GitHub Copilot, Windsurf, OpenCode, Kiro, and any
# agent that reads ~/.agents/skills.
#
# Alfred Pro (the paid playbooks) is the private `pro` submodule. If your GitHub login can read
# wednesday-solutions/alfred-pro, this script fetches it and links Pro too. Everyone else gets the free sets,
# with no prompt and no error. ALFRED_PRO=0 skips it.
set -euo pipefail

REPO="${ALFRED_REPO:-${OFF_GRID_SKILLS_REPO:-https://github.com/wednesday-solutions/alfred.git}}"
# Earlier installs live in ~/.off-grid-skills; keep updating that copy so nothing is linked twice.
if [[ -z "${ALFRED_HOME:-}${OFF_GRID_SKILLS_HOME:-}" && -d "$HOME/.off-grid-skills/.git" && ! -d "$HOME/.alfred" ]]; then
  HOME_DIR="$HOME/.off-grid-skills"
else
  HOME_DIR="${ALFRED_HOME:-${OFF_GRID_SKILLS_HOME:-$HOME/.alfred}}"
fi

# agent config folder (detect) -> its global skills folder
TARGETS=(
  "$HOME/.claude|$HOME/.claude/skills"
  "$HOME/.agents|$HOME/.agents/skills"
  "$HOME/.codex|$HOME/.agents/skills"
  "$HOME/.cursor|$HOME/.cursor/skills"
  "$HOME/.gemini|$HOME/.gemini/skills"
  "$HOME/.copilot|$HOME/.copilot/skills"
  "$HOME/.codeium/windsurf|$HOME/.codeium/windsurf/skills"
  "$HOME/.config/opencode|$HOME/.config/opencode/skills"
  "$HOME/.kiro|$HOME/.kiro/skills"
)

# <set>/skills/<name>/SKILL.md, plus pro/<set>/skills/<name>/SKILL.md when the Pro submodule is there
skills() {
  {
    find "$HOME_DIR" -mindepth 4 -maxdepth 4 -path "*/skills/*" -name SKILL.md -not -path '*/.git/*' -exec dirname {} \;
    if [[ -d "$HOME_DIR/pro" ]]; then
      find "$HOME_DIR/pro" -mindepth 4 -maxdepth 4 -path "*/skills/*" -name SKILL.md -not -path '*/.git/*' -exec dirname {} \;
    fi
  } | sort
}

# Fetch the private Pro submodule if this machine's git can read it, over https (git credential helper or gh) or
# ssh. Never prompts. If neither works you get the free sets.
fetch_pro() {
  GIT_TERMINAL_PROMPT=0 GCM_INTERACTIVE=never GIT_SSH_COMMAND="ssh -o BatchMode=yes -o ConnectTimeout=10" \
    git -C "$HOME_DIR" submodule update --init --depth 1 --quiet pro >/dev/null 2>&1
}
pro() {
  [[ "${ALFRED_PRO:-1}" != "0" && -f "$HOME_DIR/.gitmodules" ]] || return 0
  fetch_pro && return 0
  git -C "$HOME_DIR" config submodule.pro.url git@github.com:wednesday-solutions/alfred-pro.git
  fetch_pro && return 0
  git -C "$HOME_DIR" config --unset submodule.pro.url || true
}

if [[ "${1:-}" == "--uninstall" ]]; then
  for t in "${TARGETS[@]}"; do
    dest="${t#*|}"; [[ -d "$dest" ]] || continue
    for link in "$dest"/*; do
      [[ -L "$link" && "$(readlink "$link")" == "$HOME_DIR"/* ]] && rm "$link" && echo "removed $link"
    done
  done
  exit 0
fi

command -v git >/dev/null || { echo "git is required"; exit 1; }
if [[ -d "$HOME_DIR/.git" ]]; then
  git -C "$HOME_DIR" pull --ff-only --quiet
else
  git clone --depth 1 --quiet "$REPO" "$HOME_DIR"
fi
pro

linked=0; agents=()
for t in "${TARGETS[@]}"; do
  detect="${t%%|*}"; dest="${t#*|}"
  # always install for the shared ~/.agents/skills folder; others only if that agent is installed
  [[ -d "$detect" || "$dest" == "$HOME/.agents/skills" ]] || continue
  [[ " ${agents[*]-} " == *" $dest "* ]] && continue
  agents+=("$dest"); mkdir -p "$dest"
  while read -r s; do
    name="$(basename "$s")"; link="$dest/$name"
    if [[ -e "$link" && ! -L "$link" ]]; then echo "skipped $link (you already have a skill with this name)"; continue; fi
    ln -sfn "$s" "$link"; linked=$((linked + 1))
  done < <(skills)
done

if [[ -n "$(ls -A "$HOME_DIR/pro" 2>/dev/null)" ]]; then pro_note=", Alfred Pro included"; else pro_note=""; fi
echo "Installed $(skills | wc -l | tr -d ' ') skills${pro_note} into ${#agents[@]} agent folders:"
printf '  %s\n' "${agents[@]}"
echo "Update any time: bash $HOME_DIR/install.sh"
echo "Try it in your agent: \"Use test-like-a-user on the checkout flow.\""
echo
echo "These are 15 of Alfred's playbooks. The other 176 (get your first customers, get found on Google and"
echo "in ChatGPT, price it, ship it) come with Alfred itself, free to start. Connect it in one line:"
if command -v claude >/dev/null 2>&1; then
  echo "  claude mcp add --transport http alfred https://www.wednesday.is/api/mcp"
fi
if command -v codex >/dev/null 2>&1; then
  echo "  codex mcp add alfred --url https://www.wednesday.is/api/mcp && codex mcp login alfred"
fi
echo "  Claude, ChatGPT, Cursor and the rest: https://www.wednesday.is/alfred/?utm_source=github&utm_medium=install-sh#add"
