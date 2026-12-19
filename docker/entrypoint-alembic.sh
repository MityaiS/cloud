#!/usr/bin/env bash

set -e

until docker compose ps prod_db --status running | grep -q prod_db; do
    echo "Проверка базы данных..."
    sleep 1
done 

if [ "${SKIP_MIGRATIONS}" = "true" ]; then 
    echo "Пропускаю автоматическую миграцию (SKIP_MIGRATIONS=true)"
else 
    echo "Выполнение миграции..."
    alembic upgrade head 
fi

exec "$@"