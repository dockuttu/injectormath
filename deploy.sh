#!/usr/bin/env bash
# deploy.sh — injectormath.com (runs ON the VPS from /root/injectormath-src)
set -euo pipefail
SRC="${SRC:-/root/injectormath-src}"; LIVE="${LIVE:-/root/injectormath}"; BRANCH="${BRANCH:-main}"
cd "$SRC"
git fetch origin --quiet || { echo "!! git fetch failed — aborting, live site untouched"; exit 1; }
git reset --hard "origin/$BRANCH"
echo "    now at: $(git rev-parse --short HEAD) — $(git log -1 --pretty=%s)"
mkdir -p "$LIVE"
rm -rf "$LIVE/site.new"; cp -a bundle/site "$LIVE/site.new"
rm -rf "$LIVE/site.old"; [ -d "$LIVE/site" ] && mv "$LIVE/site" "$LIVE/site.old"
mv "$LIVE/site.new" "$LIVE/site"
cp -f bundle/docker-compose.yml "$LIVE/docker-compose.yml"; cp -f bundle/nginx.conf "$LIVE/nginx.conf"
cd "$LIVE" && docker compose up -d --force-recreate --remove-orphans
docker ps --format 'table {{.Names}}\t{{.Status}}' | grep -E 'NAMES|injectormath' || true
echo "==> Deploy complete."
