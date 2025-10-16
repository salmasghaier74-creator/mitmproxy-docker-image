# mitmproxy via Docker

This setup lets you run the official [mitmproxy](https://mitmproxy.org/) image with persisted certificates and easy port mappings.

## Services
- `mitmproxy` (profile: `cli`): Interactive terminal UI on the proxy port 8080.
- `mitmweb` (profile: `web`): Web UI on port 8081 with the proxy still on 8080.

Certificates and data persist in the Docker named volume `mitmproxy-data` (compose may prefix the actual volume name based on your folder). This helps when installing the mitmproxy CA on devices just once.

## Requirements
- Docker Desktop (Windows)

## Quick start (Windows PowerShell)

Start mitmproxy (interactive console UI) in the background:

```powershell
# In this folder
docker compose up -d
```

View logs or attach to the TUI:

```powershell
docker compose logs -f
docker attach mitmproxy
```

Start the web UI instead of the TUI:

```powershell
docker compose down ; docker compose --profile web up -d
```

Stop and remove containers:

```powershell
docker compose down
```

## Ports
- Proxy: http(s) via `http://localhost:8080` (configure your device/app to use this as HTTP and HTTPS proxy)
- Web UI: `http://localhost:8081` (only when using the `mitmweb` service)

## Install the mitmproxy CA certificate
1. With the container running and your client using the proxy, open:
   - `http://mitm.it` in a browser on the client device, or
   - Fetch from the container volume at `/home/mitmproxy/.mitmproxy/`
2. Follow the instructions to install the CA for your platform.

Certificates persist in the named volume, so you don't need to reinstall after container restarts.

## Customization (optional)
- Use the provided `Dockerfile` to bake in addons or default flags. Example build:

```powershell
docker build -t my-mitmproxy .
# then in docker-compose.yml, change the image to `my-mitmproxy`
```

- Add extra mitmproxy flags by editing the `command` of the service in `docker-compose.yml`.

## Notes
- On Windows, named volumes avoid file permission issues with bind mounts (especially on OneDrive paths).
- If you need the host machine address from inside containers, `host.docker.internal` is available on Docker Desktop.
