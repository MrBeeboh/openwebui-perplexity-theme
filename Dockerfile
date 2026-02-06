FROM ghcr.io/open-webui/open-webui:main

# Copy custom CSS into the location Open WebUI loads additional styles from
COPY custom.css /app/build/static/custom.css