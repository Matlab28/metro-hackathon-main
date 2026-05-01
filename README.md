# Metro Hackathon

Full-stack demo with a FastAPI backend and a Vite/React frontend.

## Setup

```sh
npm run setup
```

This creates `.venv`, installs the Python backend dependencies, and installs the frontend dependencies from `frontend/package-lock.json`.

## Run

```sh
npm run dev
```

The backend runs on `http://localhost:8000` and the frontend runs on the Vite URL printed in the terminal, usually `http://localhost:5173`.

By default the backend uses demo data, so no video file is required.

## Optional Backend Data

Create `backend/.env` from `backend/.env.example` if you want to use a real video or precomputed zone counts:

```sh
VIDEO_PATH=/absolute/path/to/platform.avi
ZONE_JSON=/absolute/path/to/zone_counts.json
```

If both are unset, the app stays in demo mode.
