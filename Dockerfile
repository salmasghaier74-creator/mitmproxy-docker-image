# Optional customization image for mitmproxy
# Build only if you need to bake in addons, certs, or default flags
FROM mitmproxy/mitmproxy:latest

# Example: add your own mitmproxy addon scripts
# COPY addons/ /home/mitmproxy/.mitmproxy/addons/

# Default entrypoint (can be overridden by docker-compose or docker run)
CMD ["mitmproxy"]
