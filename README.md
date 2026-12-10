# AWC Agent App

## Project structure

```
awc-agent-app/
├── backend/              # FastAPI service
│   ├── app/
│   │   └── main.py       # App entrypoint (GET /health)
│   ├── Dockerfile
│   └── requirements.txt
├── frontend/
├── tests/
└── docker-compose.yml
```

## Prerequisites

- [Docker](https://docs.docker.com/get-docker/) with Docker Compose v2 (for containerized runs)
- Python 3.12+ and [uv](https://docs.astral.sh/uv/) (for local development)

## Run with Docker Compose (recommended)

From the repository root:

```bash
# Build the image and start the stack in the background
docker compose up -d --build

# Verify the service is healthy
curl http://localhost:8000/health
# {"status":"ok"}
```

Useful commands:

| Command | Description |
| --- | --- |
| `docker compose ps` | Show running services and their health status |
| `docker compose logs -f backend` | Tail backend logs |
| `docker compose up -d --build` | Rebuild and redeploy after code changes |
| `docker compose down` | Stop and remove the containers |

## Build and run the backend image directly

If you don't want to use Compose:

```bash
docker build -t awc-agent-backend ./backend
docker run -d --name awc-agent-backend -p 8000:8000 awc-agent-backend
```

## Local development (without Docker)

```bash
cd backend
uv venv
source .venv/bin/activate
uv pip install -r requirements.txt
uvicorn app.main:app --reload
```

The API is then available at http://localhost:8000.

## API

| Method | Path | Description |
| --- | --- | --- |
| `GET` | `/health` | Health check, returns `{"status": "ok"}` |
| `GET` | `/docs` | Interactive Swagger UI |
| `GET` | `/redoc` | ReDoc API documentation |
