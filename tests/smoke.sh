#!/usr/bin/env bash
# Smoke test for dgcosenza/jellyfin.
# Verifies rootless + read-only + cap_drop ALL execution (uid 1000),
# /health == Healthy, /System/Info/Public JSON, and jellyfin-ffmpeg binary.
set -euo pipefail

IMAGE="${1:-${IMAGE:-dgcosenza/jellyfin:latest}}"
NAME="${NAME:-jellyfin-smoke}"

cleanup() {
  docker rm -f "$NAME" >/dev/null 2>&1 || true
}
trap cleanup EXIT

echo "== 1. Hardened rootless + read-only run (uid 1000, cap_drop ALL)"
docker run -d --name "$NAME" \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /config:uid=1000,gid=1000,mode=0750 \
  --tmpfs /cache:uid=1000,gid=1000,mode=0750 \
  --tmpfs /tmp:noexec,nosuid,size=64m \
  "$IMAGE"

for _ in $(seq 1 45); do
  status="$(docker inspect -f '{{if .State.Health}}{{.State.Health.Status}}{{else}}none{{end}}' "$NAME")"
  [ "$status" = "healthy" ] && break
  [ "$status" = "unhealthy" ] && { docker logs "$NAME"; exit 1; }
  sleep 2
done
if [ "$(docker inspect -f '{{.State.Health.Status}}' "$NAME")" != "healthy" ]; then
  docker logs "$NAME"
  exit 1
fi
test "$(docker exec "$NAME" id -u)" = "1000"

HEALTH="$(docker exec "$NAME" curl -fsS http://127.0.0.1:8096/health)"
test "$HEALTH" = "Healthy"
INFO="$(docker exec "$NAME" curl -fsS http://127.0.0.1:8096/System/Info/Public)"
grep -q '"Version"' <<< "$INFO"
docker exec "$NAME" /usr/lib/jellyfin-ffmpeg/ffmpeg -version | head -n 1
echo "Smoke test passed."
