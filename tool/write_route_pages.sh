#!/usr/bin/env bash
# Give every app route its own HTML page so GitHub Pages answers 200 for it.
# Usage: tool/write_route_pages.sh <built web dir>   (run from the repo root)
set -euo pipefail

out="${1:?usage: write_route_pages.sh <web build dir>}"
[ -f "$out/index.html" ] || { echo "no $out/index.html" >&2; exit 1; }

# Routes come from the widgets themselves: static String routePath = '/xyz';
routes=$(grep -rhoE "static String routePath = '/[^']+'" lib \
  | sed -E "s/.*'(\/[^']+)'/\1/" | sort -u)

count=0
for r in $routes; do
  case "$r" in
    *[!A-Za-z0-9/_-]*) echo "skip unexpected route: $r" >&2; continue ;;
  esac
  dest="$out${r}.html"
  mkdir -p "$(dirname "$dest")"
  cp "$out/index.html" "$dest"
  count=$((count + 1))
done
echo "wrote $count route pages"
