#!/usr/bin/env bash

set -e

cd /app/cloud-storage

if [ "${SKIP_MIGRATIONS}" = "true" ]; then 
    echo "Пропускаю автоматическую миграцию (SKIP_MIGRATIONS=true)"
else 
    echo "Выполнение миграции..."
    alembic -c / upgrade head 
fi

exec "$@"