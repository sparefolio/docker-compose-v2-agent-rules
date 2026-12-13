# Docker & Compose v2 Engineering Rules (Drop-in AGENTS.md Snippet)

Copy these rules into your project's `AGENTS.md` or `CLAUDE.md` so coding agents stop generating outdated Dockerfiles and Compose v1 configs.

## Mandatory Docker Rules

1. **Docker Compose v2 only:**
   - Always name the file `compose.yaml` (not legacy `docker-compose.yml` unless an existing repo requires it).
   - Never include the deprecated top-level `version:` key.
   - Always use `docker compose` (with a space), never `docker-compose`.
2. **Pin explicit, supported base image tags:**
   - Never use `:latest` for language runtimes or databases.
   - Prefer minimal maintained tags: `python:3.12-slim`, `node:22-alpine`, `postgres:17-alpine`, `redis:7-alpine`, `nginx:1.27-alpine`.
3. **Multi-stage builds and layer caching:**
   - Copy dependency manifests (`requirements.txt`, `package.json` + lockfile) and install dependencies *before* copying application source code.
   - Use multi-stage builds so compilers and build caches do not ship in the runtime image.
4. **Security defaults:**
   - Never run application processes as `root` in production images; create and switch to a dedicated non-root `USER` (or use the built-in `node` user).
   - Always include a `.dockerignore` excluding `.git`, `.env`, `node_modules`, `.venv`, `__pycache__`, and local build artifacts.
   - Bind local-only dev databases to `127.0.0.1:<port>:<port>` instead of exposing `0.0.0.0`.
   - Never hardcode secrets in `Dockerfile` or `compose.yaml`; read them from `.env` and commit `.env.example` only.
5. **Startup reliability and graceful shutdown:**
   - Bind web servers inside containers to `0.0.0.0`, never `127.0.0.1`.
   - Use JSON exec form in `CMD` (`CMD ["node", "server.js"]`) so PID 1 receives `SIGTERM` cleanly.
   - Define `healthcheck` on database/cache services and use `depends_on: { service: { condition: service_healthy } }` for dependent app services.
6. **Safe verification:**
   - Validate Compose files with `docker compose config` before starting services.
   - Never run `docker compose down -v` or `docker system prune --volumes` without warning that persistent volume data will be deleted.
