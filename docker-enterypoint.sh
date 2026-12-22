#!/bin/sh

set -e # Exit if error happened

php artisan migrate --force
# php artisan db:seed
# php artisan optimize:clear
php artisan optimize

exec "$@"
