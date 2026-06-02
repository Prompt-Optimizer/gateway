# gateway

Nginx reverse proxy for the prompt-optimizer stack. Routes HTTP requests between the frontend, API gateway, and auth service. Proxies SSE connections for streaming real-time optimization progress.

## Stack

- Nginx 1.29-alpine
- Upstreams:
  - `auth-service` → `auth:3000`
  - `optimization-gateway` → `optimization-gateway:3000`

## Run

```bash
docker compose up
```

Listens on port **80**.

## Structure

```
nginx.conf          # main config
upstream.conf       # upstream definitions
routes/             # per-service location blocks
modules/            # nginx module configs
```
