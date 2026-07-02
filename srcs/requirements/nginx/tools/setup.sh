#!/bin/sh
set -euo pipefail

NGINX_CONF=/nginx-docker/conf/nginx.conf
NGINX_CONF_TARGET=/etc/nginx/nginx.conf

if [ -f "$NGINX_CONF" ]; then
    echo "Nginx config file \"$NGINX_CONF\" found"
    echo "Moving to \"$NGINX_CONF_TARGET\""
    mv -f $NGINX_CONF $NGINX_CONF_TARGET
elif [ -f "$NGINX_CONF_TARGET" ]; then
    echo "Using config at $NGINX_CONF_TARGET"
else
    echo "ERROR: No existing Nginx config at $NGINX_CONF"
    exit 1
fi

# On standard Alpine Nginx, custom virtual hosts must go in /etc/nginx/http.d/
TARGET_DIR=/etc/nginx/http.d
TARGET_CONF="$TARGET_DIR/$DOMAIN_NAME.conf"

# Alpine creates a default site config at /etc/nginx/http.d/default.conf.
# This default site listens on port 80 and will clash with custom ports
if [ -f "$TARGET_DIR/default.conf" ]; then
    echo "Removing default Alpine Nginx config..."
    rm -f "$TARGET_DIR/default.conf"
fi

TEMPLATE=/nginx-docker/conf/server.conf.tmpl

# Substitute only the intended environment variables in the template (if present).
if [ -f "$TEMPLATE" ]; then
    echo "Config template \"$TEMPLATE\" found"
    echo "Generating config file \"$TARGET_CONF\""
    envsubst '\${DOMAIN_NAME} \${NGINX_LISTEN_PORT} \${NGINX_HOST_PORT} \${CERT_NAME} \${KEY_NAME} \${CERT_PATH} \${KEY_PATH} \${WEB_DATA} \${WP_CONTAINER_NAME} \${PHPFPM_HOST} \${PHPFPM_LISTEN_PORT}' < "$TEMPLATE" > "$TARGET_CONF"
    rm -rf "$TEMPLATE"
else
    echo "No template found at $TEMPLATE"
    if [ -f "$TARGET_CONF" ]; then
        echo "Config \"$TARGET_CONF\" found, continuing (container restart)"
    else
        echo "ERROR: No template and no existing config at $TARGET_CONF"
        exit 1
    fi
fi

# Validate nginx configuration before starting
if /usr/sbin/nginx -t >/dev/null 2>&1; then
    echo "nginx configuration test: OK"
else
    echo "nginx configuration test: FAILED"
    /usr/sbin/nginx -t || true
    exit 1
fi

# Run Nginx in the foreground
exec /usr/sbin/nginx -g "daemon off;"