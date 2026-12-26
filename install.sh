#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
STAMP="$(date +%Y%m%d-%H%M%S)"
BACKUP="$HOME/.local/state/nocturne-backups/$STAMP"

install_config_dir() {
  local name="$1" source="$ROOT/$1" target="$CONFIG_HOME/$1"
  [[ -d "$source" ]] || return 0
  mkdir -p "$target"
  while IFS= read -r -d '' file; do
    local relative="${file#"$source/"}" destination="$target/$relative"
    if [[ -e "$destination" ]]; then
      mkdir -p "$BACKUP/$name/$(dirname "$relative")"
      cp -a "$destination" "$BACKUP/$name/$relative"
    fi
    install -D -m 0644 "$file" "$destination"
  done < <(find "$source" -type f ! -name '.gitkeep' -print0)
  printf 'Installed %s configuration.\n' "$name"
}

echo "Nocturne installer — no packages will be installed."
echo "Existing files will be backed up to: $BACKUP"
read -r -p 'Continue? [y/N] ' answer
[[ "$answer" =~ ^[Yy]$ ]] || { echo 'Cancelled.'; exit 0; }
install_config_dir waybar
install_config_dir kitty
install_config_dir dunst
echo "Done. Hyprland configuration was not changed."
[[ ! -d "$BACKUP" ]] || echo "Backups: $BACKUP"
