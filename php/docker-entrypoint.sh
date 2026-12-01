#!/bin/sh
set -e

if [ "$1" = "php-fpm" ]; then
    echo "[app] Calentando la caché de Symfony (APP_ENV=$APP_ENV)..."
    php bin/console cache:warmup --no-interaction

    if [ -d migrations ]; then
        echo "[app] Ejecutando migraciones de Doctrine..."
        php bin/console doctrine:migrations:migrate --no-interaction --allow-no-migration
    fi
fi

exec "$@"
