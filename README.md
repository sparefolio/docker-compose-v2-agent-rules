# Docker Compose v2 Agent Rules & Diagnostic Script

Stop AI coding agents from generating legacy `docker-compose` v1 commands, deprecated `version: '3.8'` headers, root containers, and EOL `node:18` Dockerfiles.

## What is included (MIT Licensed, Free)

1. **`AGENTS.md`** - Drop-in Docker & Compose v2 engineering rules for Claude Code, Codex, Cursor, OpenCode, and Antigravity.
2. **`docker-debug.sh`** - Safe, read-only bash diagnostic snapshot covering Docker/Compose v2 versions, daemon health, exited/OOM-killed container logs, CPU/RAM stats, and `docker system df` disk usage.

## Quick Start

```bash
# Run read-only Docker diagnostic snapshot
chmod +x docker-debug.sh
./docker-debug.sh

# Copy rules into any project repo for coding agents
cp AGENTS.md /path/to/your-project/AGENTS.md
```

## Free Printable Compose v2 Cheat Sheet

Want the companion 1-page printable A4/Letter Docker Compose v2 cheat sheet PDF bundled with these two scripts? Download it free ($0): https://sparefolio.gumroad.com/l/docker-compose-v2-cheat-sheet-kit?utm_source=github&utm_medium=docker_repo

## Want the full guide and 4 runnable production stacks?

These files come from **Practical Docker & Compose v2: From Zero to Production Containers (2026 Edition)** by [Sparefolio](https://sparefolio.com):
- 14-page visual guide + 9-page exercise solutions + 1-page printable Compose v2 cheat sheet
- 4 syntax-verified multi-stage Compose v2 stacks (Flask 3 + Gunicorn + Redis 7, Node 22 Express with graceful SIGTERM, FastAPI + Uvicorn, PostgreSQL 17 + Redis 7 + Adminer)

View the full guide and Production Starter Kit: https://sparefolio.gumroad.com/l/practical-docker-compose-v2?utm_source=github&utm_medium=docker_repo
