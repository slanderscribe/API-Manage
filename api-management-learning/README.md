# API Management Learning Project

Stages 1 to 8 of a hands-on API management project: a FastAPI backend on Railway (see the repo root) behind a Kong gateway running locally in Docker.

## Files
- `docker-compose.yml`: runs Kong 3.15 locally.
- `kong.example.yml`: gateway config with placeholder keys. Copy it to `kong.yml` and replace the placeholders with your own keys. Do not commit `kong.yml`.
- `make-traffic.ps1`: sends mixed traffic through the gateway. Replace the placeholder keys first.
- `summarize-logs.ps1`: summarizes gateway logs by consumer.
- `portal/index.html` and `portal/openapi.yaml`: developer how-to page and API spec.

## Setup
1. Copy `kong.example.yml` to `kong.yml` and insert your keys.
2. Run `docker compose up -d` from this folder.
3. Test with `curl.exe -H "apikey: YOUR_KEY" http://localhost:8000/records`.
