#! /usr/bin/env bash

set -o pipefail # Set the status code take the one that failed not the last one
set -e          # Exit if error happened
set -u          # Exit if use variable that dose not exists

if [[ "${TRACE-0}" == "1" ]]; then set -o xtrace; fi

php artisan migrate
php artisan db:seed
php artisan optimize:clear

exec "$@"
