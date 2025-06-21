#!/bin/sh

echo "Substituting environment variables in nginx template..."
envsubst '$DOMAIN $VIRTUAL_HOST $TRAEFIK_PROJECT_NAME $TRAEFIK_FRONTEND_RULE' \
    < /etc/nginx/nginx.template > /etc/nginx/conf.d/default.conf

echo "Starting Nginx..."
exec "$@"