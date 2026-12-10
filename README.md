# AWC Agent App

## Project structure

```
awc-agent-app/
├── backend/              # FastAPI service
│   ├── app/
│   │   └── main.py       # App entrypoint (GET /health)
│   ├── scripts/
│   │   ├── start_app.sh  # Installs deps and starts the API (Workbench + local)
│   │   └── launch_app.py # Python wrapper for Workbench versions that need a .py script
│   └── requirements.txt
├── frontend/
└── tests/
```

## Deploy to Cloudera AI Workbench

The backend runs as a Workbench **Application** on a standard Python runtime.

1. **Create a project** in Workbench from this Git repository.
2. Go to **Applications → New Application** and set:

   | Field | Value |
   | --- | --- |
   | Name | `AWC Agent API` |
   | Subdomain | e.g. `awc-agent-api` |
   | Script | `backend/scripts/start_app.sh`, or `backend/scripts/launch_app.py` if your Workbench only accepts Python scripts |
   | Editor / Kernel | Any editor, **Python 3.12** |
   | Resource profile | 1 vCPU / 2 GiB is plenty |

3. Click **Create Application**. On start, `start_app.sh` installs
   `backend/requirements.txt` and starts uvicorn on `127.0.0.1:$CDSW_APP_PORT`,
   the port Workbench assigns.
4. Open the application URL, e.g. `https://awc-agent-api.<your-workbench-domain>/health`.
   It should return `{"status":"ok"}`.

**Redeploying:** pull the latest code into the project (e.g. `git pull` from a
session terminal), then **Restart** the application.

**Access:** applications sit behind Workbench login by default. To call the API
programmatically, send a Workbench API key as a bearer token
(`Authorization: Bearer <api-key>`), or ask an admin to allow unauthenticated
access to applications.

## Local development

Requires Python 3.12+ and [uv](https://docs.astral.sh/uv/). Run all commands
from the repository root.

**1. Create and activate a virtual environment** (one-time; `--seed` includes
pip, which `start_app.sh` uses):

```bash
uv venv --seed backend/.venv
source backend/.venv/bin/activate
```

**2. Start the API**, either way:

- Same startup as Workbench (installs requirements, then starts the server;
  uses `backend/.venv` even if it isn't activated):

  ```bash
  ./backend/scripts/start_app.sh
  ```

- With auto-reload on code changes, for development:

  ```bash
  uv pip install -r backend/requirements.txt
  uvicorn app.main:app --app-dir backend --reload
  ```

The API is then available at http://localhost:8000 (try
http://localhost:8000/health). Stop it with `Ctrl+C`.

## API

| Method | Path | Description |
| --- | --- | --- |
| `GET` | `/health` | Health check, returns `{"status": "ok"}` |
| `GET` | `/docs` | Interactive Swagger UI |
| `GET` | `/redoc` | ReDoc API documentation |
