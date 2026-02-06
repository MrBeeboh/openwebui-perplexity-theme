# Stop and remove any previous container (ignores error if not found)
docker stop openwebui-perplexity 2>$null; docker rm openwebui-perplexity 2>$null

# Run the themed version
docker run -d `
  -p 3000:8080 `
  --add-host=host.docker.internal:host-gateway `
  -v open-webui:/app/backend/data `
  --name openwebui-perplexity `
  --restart unless-stopped `
  openwebui-perplexity
