# FROM php:8.4-fpm as app

# WORKDIR /var/www/html

# RUN apt-get update && apt-get install -y \
#     git curl zip unzip libpq-dev npm nodejs \
#     && apt-get clean && rm -rf /var/lib/apt/lists/*

# # # Useful PHP extension installer image, copy binary into your container
# COPY --from=mlocati/php-extension-installer /usr/bin/install-php-extensions /usr/local/bin/

# # # Install php extensions
# # # exit on errors, exit on unset variables, print every command as it is executed
# RUN set -eux; \
#     install-php-extensions pdo pdo_pgsql pgsql pcntl;

# # # allow super user - set this if you use Composer as a
# # # super user at all times like in docker containers
# ENV COMPOSER_ALLOW_SUPERUSER=1

# # # obtain composer using multi-stage build
# # # https://docs.docker.com/build/building/multi-stage/
# COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

# COPY ./src ./

# # RUN composer install --prefer-dist --no-dev --no-scripts --no-progress --no-interaction --optimize-autoloader
# RUN composer install --prefer-dist --no-dev --optimize-autoloader

# RUN npm install

# CMD sh -c "\
#     php artisan key:generate && \
#     php artisan migrate:fresh --seed && \
#     php artisan wayfinder:generate --with-form && \
#     npm install && \
#     npm run build && \
#     php artisan serve --host=0.0.0.0 --port=8000 \
# "

FROM php:8.3-cli

# Copy Node.js from official Node image
COPY --from=node:20 /usr/local/lib/node_modules /usr/local/lib/node_modules
COPY --from=node:20 /usr/local/bin/node /usr/local/bin/node
RUN ln -s /usr/local/lib/node_modules/npm/bin/npm-cli.js /usr/local/bin/npm

COPY --from=mlocati/php-extension-installer /usr/bin/install-php-extensions /usr/local/bin/

RUN set -eux; \
    install-php-extensions pdo pdo_pgsql pgsql pcntl;

# Install PHP extensions required by Laravel
RUN apt-get update && apt-get install -y \
    git \
    curl \
    libpng-dev \
    libonig-dev \
    libxml2-dev \
    zip \
    unzip \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# Install Composer
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

# Set working directory
WORKDIR /var/www/html

# Copy application files
COPY ./src ./

# Install dependencies
RUN composer install --no-interaction --optimize-autoloader
RUN npm install

# Expose ports for Laravel and Vite
EXPOSE 8000 5173

# Start script that runs both servers
COPY docker-entrypoint.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/docker-entrypoint.sh

ENTRYPOINT ["docker-entrypoint.sh"]
