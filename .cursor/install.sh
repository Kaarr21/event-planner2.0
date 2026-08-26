#!/usr/bin/env bash
# Idempotent repository bootstrap for the Cloud Agent environment.
set -euo pipefail

cd "$(dirname "$0")/.."

composer install --no-interaction --prefer-dist --no-progress

npm ci

if [ ! -f .env ]; then
    cp .env.example .env
fi

php artisan key:generate --force

touch database/database.sqlite

php artisan migrate --force --graceful

npm run build
