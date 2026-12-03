#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

mkdir -p "$repo_dir/contexts/events" "$repo_dir/contexts/memory"

install_if_missing() {
  local source_file="$1"
  local target_file="$2"
  local relative_target="${target_file#"$repo_dir/"}"

  if [[ -e "$target_file" ]]; then
    printf 'kept    %s\n' "$relative_target"
  else
    cp "$source_file" "$target_file"
    printf 'created %s\n' "$relative_target"
  fi
}

install_if_missing "$repo_dir/templates/USER.md" "$repo_dir/contexts/USER.md"
install_if_missing "$repo_dir/templates/PERSONAL_PRACTICES.md" "$repo_dir/contexts/PERSONAL_PRACTICES.md"

for source_file in "$repo_dir"/templates/memory/*.md; do
  install_if_missing "$source_file" "$repo_dir/contexts/memory/$(basename "$source_file")"
done

printf 'ready   Open this folder with your AI Agent and ask it to read AGENTS.md.\n'
