#!/usr/bin/env bash
# Read-only Docker diagnostic snapshot (makes zero changes to containers or volumes).
set -euo pipefail

echo "=== 1. Docker & Compose v2 Versions ==="
if ! command -v docker >/dev/null 2>&1; then
  echo "ERROR: docker binary not found in PATH."
  exit 1
fi
docker --version
docker compose version || echo "WARNING: Docker Compose v2 plugin not found."

echo ""
echo "=== 2. Daemon Connectivity ==="
if ! docker info --format 'Server: {{.ServerVersion}} | OS: {{.OperatingSystem}} | Containers: {{.Containers}} (Running: {{.ContainersRunning}})' 2>/dev/null; then
  echo "ERROR: Cannot reach Docker daemon. Is Docker running, or does your user need docker group permissions?"
  exit 1
fi

echo ""
echo "=== 3. Running & Recently Exited Containers ==="
docker ps -a --format "table {{.Names}}\t{{.Image}}\t{{.Status}}\t{{.Ports}}"

echo ""
echo "=== 4. Unhealthy or Non-Zero Exited Containers ==="
PROBLEM_IDS=$(docker ps -a --filter "health=unhealthy" -q; docker ps -a --filter "status=exited" --format '{{.ID}} {{.Status}}' | awk '$0 !~ /Exited \(0\)/ {print $1}')
if [ -z "${PROBLEM_IDS// }" ]; then
  echo "None detected."
else
  for cid in $(echo "$PROBLEM_IDS" | sort -u); do
    cname=$(docker inspect --format '{{.Name}}' "$cid" | sed 's#^/##')
    cstatus=$(docker inspect --format '{{.State.Status}} (exit={{.State.ExitCode}}, oom={{.State.OOMKilled}})' "$cid")
    echo "--- $cname [$cstatus] (last 15 log lines) ---"
    docker logs --tail 15 "$cid" 2>&1 || true
  done
fi

echo ""
echo "=== 5. Resource Snapshot ==="
docker stats --no-stream --format "table {{.Name}}\t{{.CPUPerc}}\t{{.MemUsage}}\t{{.MemPerc}}" 2>/dev/null || echo "No running containers."

echo ""
echo "=== 6. Disk Usage ==="
docker system df

echo ""
echo "=== Done (read-only check) ==="
