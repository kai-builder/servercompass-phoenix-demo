# Phoenix (Elixir) Demo - Server Compass

> A production-ready Phoenix/Elixir application template for self-hosting with [Server Compass](https://servercompass.app/)

This demo shows how to install Phoenix, self host Elixir web apps, and deploy Phoenix to a VPS using [Server Compass](https://servercompass.app/) - the modern platform for self-hosted server management.

## Quick Start

### Local Development

```bash
cp .env.example .env
mix deps.get
mix run --no-halt
```

Visit [http://localhost:4000](http://localhost:4000)

### Docker

```bash
# Build
docker build -t servercompass-phoenix-demo .

# Run
docker run -p 4000:4000 --env-file .env servercompass-phoenix-demo
```

## Environment Variables

| Variable | Description | Public |
|----------|-------------|--------|
| `APP_NAME` | Application display name | Yes |
| `API_URL` | Server Compass API endpoint | Yes |
| `ENVIRONMENT` | Deployment environment | Yes |
| `VERSION` | Application version | Yes |
| `DATABASE_URL` | PostgreSQL connection string | No |
| `API_SECRET_KEY` | API authentication secret | No |
| `PORT` | HTTP server port (default: 4000) | No |

Public variables are rendered on the landing page. `DATABASE_URL` and `API_SECRET_KEY` are loaded server-side only and never exposed to the browser.

## Endpoints

| Route | Description |
|-------|-------------|
| `GET /` | Landing page with public env vars |
| `GET /api/env` | JSON response with public env vars |
| `GET /health` | Health check (`{"status":"ok"}`) |

## Project Structure

```
.
├── lib/
│   ├── app/
│   │   └── application.ex       # OTP supervision tree
│   └── app_web/
│       ├── endpoint.ex          # Plug.Router endpoint
│       └── controllers/
│           └── page_controller.ex
├── config/
│   ├── config.exs
│   ├── dev.exs
│   ├── prod.exs
│   └── runtime.exs
├── mix.exs
└── Dockerfile
```

## Deploy to Your VPS

Deploy this Phoenix application to any VPS in minutes with [Server Compass](https://servercompass.app/) - the modern way to self host Elixir/Phoenix applications.

1. Push this repo to GitHub
2. Connect your VPS in Server Compass
3. Point Server Compass at your repo
4. Set your environment variables
5. Deploy

Server Compass handles Docker builds, port mapping, SSL, and zero-downtime restarts so you can focus on your app.

## Deployed with Server Compass

[Server Compass](https://servercompass.app/) makes it simple to deploy Phoenix to a VPS, manage environment variables, and keep your self-hosted Elixir apps running reliably.

---

**Keywords:** self host Phoenix, deploy Phoenix to VPS, install Elixir Phoenix, self-hosted Elixir, Phoenix docker deployment, self host Elixir
