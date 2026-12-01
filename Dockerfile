# =====================================================================
# ETAPA 1: base
# =====================================================================
FROM php:8.3-fpm-alpine AS base

COPY --from=mlocati/php-extension-installer:2 /usr/bin/install-php-extensions /usr/local/bin/
RUN install-php-extensions pdo_mysql intl opcache zip

RUN cp "$PHP_INI_DIR/php.ini-production" "$PHP_INI_DIR/php.ini"
COPY php/conf.d/app.ini $PHP_INI_DIR/conf.d/zz-app.ini

WORKDIR /var/www/html

# =====================================================================
# ETAPA 2: build
# =====================================================================
FROM base AS build

COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

ENV APP_ENV=prod \
    COMPOSER_ALLOW_SUPERUSER=1

COPY composer.json composer.lock symfony.* ./
RUN composer install --no-dev --no-scripts --no-autoloader --prefer-dist --no-progress --no-interaction

COPY . .

RUN composer dump-autoload --no-dev --classmap-authoritative \
 && composer run-script --no-dev post-install-cmd \
 && if [ -f importmap.php ]; then php bin/console asset-map:compile; fi \
 && mkdir -p var public/uploads \
 && rm -rf var/cache/* var/log/*

# =====================================================================
# ETAPA 3: app (PHP-FPM)
# =====================================================================
FROM base AS app

LABEL maintainer="alumno@iesalixar.org" \
      description="Aplicación Symfony (PHP-FPM)"

ENV APP_ENV=prod

COPY --from=build --chown=www-data:www-data /var/www/html /var/www/html
COPY php/docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh
RUN chmod +x /usr/local/bin/docker-entrypoint.sh

USER www-data
EXPOSE 9000

ENTRYPOINT ["docker-entrypoint.sh"]
CMD ["php-fpm"]

# =====================================================================
# ETAPA 4: proxy (Nginx)
# =====================================================================
FROM nginx:1.27-alpine AS proxy

RUN apk add --no-cache openssl

COPY --from=build /var/www/html/public /var/www/html/public
RUN mkdir -p /var/www/html/public/uploads && chown -R 82:82 /var/www/html/public/uploads

COPY nginx/nginx.conf /etc/nginx/nginx.conf
COPY nginx/docker-entrypoint.sh /docker-entrypoint.sh
RUN chmod +x /docker-entrypoint.sh

EXPOSE 80 443
ENTRYPOINT ["/docker-entrypoint.sh"]
