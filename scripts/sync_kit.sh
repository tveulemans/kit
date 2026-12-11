#!/usr/bin/env bash
# Copy the shared kit into an app. Usage: sync_kit.sh <app-kit-dir> [full|core]
#   full = kit.css (tokens, fonts, base and components); core = kit.core.css (tokens, fonts and base only, saved as kit.css)
# Each app keeps its own copy, so it still works offline and builds without this repository.
set -euo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"
dest="${1:?destination kit directory, for example ../tempo/www/kit}"
mode="${2:-full}"
mkdir -p "$dest/fonts"
for f in "$here"/fonts/*; do
  # Literata (reading and lyrics type) is only copied into apps that already use it
  case "$f" in *literata*) [ -f "$dest/fonts/$(basename "$f")" ] || continue ;; esac
  cp "$f" "$dest/fonts/"
done
if [ "$mode" = core ]; then cp "$here/kit.core.css" "$dest/kit.css"; else cp "$here/kit.css" "$dest/kit.css"; fi
echo "kit copied to $dest ($mode)"
