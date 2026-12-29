#!/usr/bin/env bash
# CT 129: Docker-Platz freimachen vor/neben schweren Builds (PyTorch/Flair im API-Image).
# Entfernt Build-Cache und unbenutzte Images; laufende Container behalten ihr aktuelles Image.
#
#   ./scripts/docker-disk-cleanup.sh
#   DOCKER_PRUNE_VOLUMES=1 ./scripts/docker-disk-cleanup.sh   # nur wenn du bewusst ungenutzte Volumes willst

set -euo pipefail

PRUNE_VOLUMES="${DOCKER_PRUNE_VOLUMES:-0}"

echo "==> Docker Belegung (vorher)"
docker system df || true

echo "==> Build-Cache leeren"
docker builder prune -af

echo "==> Ungenutzte Images entfernen (laufende Container unverändert)"
docker image prune -af

if [[ "$PRUNE_VOLUMES" == "1" ]]; then
  echo "==> Ungenutzte Volumes (explizit angefordert)"
  docker volume prune -f
fi

echo "==> Docker Belegung (nachher)"
docker system df || true

df -h / | tail -1