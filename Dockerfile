FROM nginx:alpine

# Copy web files
COPY index.html /usr/share/nginx/html/index.html

# Copy entrypoint script
COPY docker-entrypoint.sh /docker-entrypoint.sh
RUN chmod +x /docker-entrypoint.sh

EXPOSE 80

# Use custom entrypoint to inject env vars
ENTRYPOINT ["/docker-entrypoint.sh"]
