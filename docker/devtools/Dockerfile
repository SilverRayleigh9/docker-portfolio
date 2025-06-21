FROM node:20-bullseye

RUN npm install --global --force yarn

RUN apt-get update && apt-get install -y \
    libpq-dev \
    python \
    sudo \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /var/www/html

RUN touch /var/log/main.log

CMD ["tail","-f","/var/log/main.log"]