#!/bin/sh
# Generate env-config.js from environment variables

cat > /usr/share/nginx/html/env-config.js <<EOF
window.__ENV__ = {
  API_BASE_URL: '${VITE_API_BASE_URL:-http://localhost:8000}'
};
EOF

# Start nginx
exec nginx -g 'daemon off;'
