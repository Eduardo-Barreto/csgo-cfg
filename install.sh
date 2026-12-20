#!/usr/bin/env bash
# Links this repo into CS2, ~/.local/bin and Hyprland. Safe to run again.
set -euo pipefail

repo="$(cd "$(dirname "$(readlink -f "$0")")" && pwd)"
cs2_cfg="${CS2_CFG:-$HOME/.local/share/Steam/steamapps/common/Counter-Strike Global Offensive/game/csgo/cfg}"
hypr_local="$HOME/.config/hypr/local.lua"
caps_line="dofile(\"$repo/hypr/caps-in-games.lua\")"

link() {
  local target="$1" link_path="$2"
  if [ -L "$link_path" ] && [ "$(readlink -f "$link_path")" = "$(readlink -f "$target")" ]; then
    return
  fi
  if [ -e "$link_path" ] || [ -L "$link_path" ]; then
    mv "$link_path" "$link_path.bak.$(date +%s)"
  fi
  mkdir -p "$(dirname "$link_path")"
  ln -s "$target" "$link_path"
  echo "linked $link_path"
}

if [ -d "$cs2_cfg" ]; then
  link "$repo/cfg/oferecimentos.cfg" "$cs2_cfg/oferecimentos.cfg"
  link "$repo/cfg/oferecimentos" "$cs2_cfg/oferecimentos"
else
  echo "CS2 cfg folder not found: $cs2_cfg (set CS2_CFG)" >&2
fi

link "$repo/bin/vibrance" "$HOME/.local/bin/vibrance"

if [ -f "$hypr_local" ] && ! grep -qF "$caps_line" "$hypr_local"; then
  printf '\n%s\n' "$caps_line" >> "$hypr_local"
  echo "added caps-in-games to $hypr_local"
fi
