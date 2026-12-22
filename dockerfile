FROM php:8.4-fpm-alpine AS base

WORKDIR /var/www/html

RUN apk add --no-cache libpq libzip icu-libs \
    && apk add --no-cache --virtual .build-deps postgresql-dev libzip-dev icu-dev \
    && docker-php-ext-install pdo_pgsql zip intl opcache \
    && apk del .build-deps

FROM base AS build

RUN apk add --no-cache nodejs npm
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

COPY composer.json composer.lock ./
RUN composer install --no-dev --no-interaction --prefer-dist --no-scripts --no-autoloader

COPY package.json package-lock.json ./
RUN npm ci

COPY . .

RUN mkdir -p storage/framework/sessions storage/framework/views storage/framework/cache/data storage/logs bootstrap/cache
RUN composer dump-autoload --optimize --no-dev
RUN cp .env.example .env
RUN php artisan key:generate
RUN npm run build
RUN rm -rf node_modules .env


FROM build AS app

COPY --from=build --chown=www-data:www-data /var/www/html ./
COPY --chmod=755 docker-enterypoint.sh /usr/local/bin/

USER www-data
EXPOSE 9000
ENTRYPOINT ["docker-enterypoint.sh"]
CMD ["php-fpm"]


FROM nginx:alpine AS web

COPY --from=build /var/www/html/public /var/www/html/public
COPY nginx.conf /etc/nginx/conf.d/default.conf
