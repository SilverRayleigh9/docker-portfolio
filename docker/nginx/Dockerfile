ARG NGINX_VERSION="latest"
FROM nginx:${NGINX_VERSION}-alpine

# Met à jour les paquets et installe les dépendances nécessaires
RUN apk update && apk upgrade && apk add --no-cache \
    bash \
    curl \
    ca-certificates \
    openssl \
    nano \
    git \
    shadow

COPY entrypoint.sh /docker-entrypoint.d/entrypoint.sh
RUN dos2unix /docker-entrypoint.d/entrypoint.sh || sed -i 's/\r$//' /docker-entrypoint.d/entrypoint.sh
RUN chmod +x /docker-entrypoint.d/entrypoint.sh

# Copier le fichier de configuration Nginx template
COPY nginx.template /etc/nginx/nginx.template

# Configurer les permissions utilisateurs
ARG USER_ID=1000
ARG USER_GROUP_ID=1000
RUN usermod -u ${USER_ID} nginx && groupmod -g ${USER_GROUP_ID} nginx || true

# Démarrer Nginx
CMD ["nginx", "-g", "daemon off;"]