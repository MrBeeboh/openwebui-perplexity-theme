# Open WebUI — Perplexity-style theme

A clean, minimal theme for [Open WebUI](https://github.com/open-webui/open-webui) inspired by Perplexity: light surfaces, teal accents, no gray divider lines.

- **Light teal/slate** backgrounds
- **Teal** for primary actions and the chat input border
- **Gray** for toggle switches when off, **teal** when on
- **No visible gray lines** — borders and dividers are hidden or blended

![Screenshot](Screenshot%202026-02-05%20155118.png)

## Requirements

- [Docker](https://docs.docker.com/desktop/install/windows-install/) (or Docker Desktop)
- Open WebUI base image is pulled automatically when you build

## Quick start

**1. Clone or download this repo**

```bash
git clone https://github.com/YOUR_USERNAME/openwebui-perplexity-theme.git
cd openwebui-perplexity-theme
```

**2. Build the image**

```bash
docker build -t openwebui-perplexity .
```

**3. Run the container**

```bash
docker run -d -p 3000:8080 \
  --add-host=host.docker.internal:host-gateway \
  -v open-webui:/app/backend/data \
  --name openwebui-perplexity \
  --restart unless-stopped \
  openwebui-perplexity
```

**4. Open in browser**

Go to **http://localhost:3000** and do a hard refresh (Ctrl+Shift+R or Cmd+Shift+R) so the theme loads.

### Windows one-liner (PowerShell)

```powershell
docker run -d -p 3000:8080 --add-host=host.docker.internal:host-gateway -v open-webui:/app/backend/data --name openwebui-perplexity --restart unless-stopped openwebui-perplexity
```

## Updating the theme

After you change `custom.css`:

1. Rebuild: `docker build -t openwebui-perplexity .`
2. Recreate the container:
   ```bash
   docker stop openwebui-perplexity
   docker rm openwebui-perplexity
   docker run -d -p 3000:8080 --add-host=host.docker.internal:host-gateway -v open-webui:/app/backend/data --name openwebui-perplexity --restart unless-stopped openwebui-perplexity
   ```
3. Hard refresh the browser (Ctrl+Shift+R).

## What’s in this repo

| File | Purpose |
|------|--------|
| `Dockerfile` | Builds Open WebUI image with `custom.css` baked in |
| `custom.css` | All theme styles (colors, no gray lines, toggles) |
| `run.ps1` | PowerShell script to stop/remove and run the container (Windows) |
| `start-ai-stack.bat` | Optional Windows startup script (Docker + Open WebUI + ComfyUI + LM Studio) |

## Customization

Edit `custom.css` and change the `:root` variables at the top (e.g. `--teal-primary`, `--surface`) to match your preferred colors, then rebuild and recreate the container as above.

## License

MIT — see [LICENSE](LICENSE).

## Credits

- [Open WebUI](https://github.com/open-webui/open-webui) — the app this themes
- Inspired by Perplexity’s UI
