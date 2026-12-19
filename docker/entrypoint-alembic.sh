#! /usr/bin/env bash

set -e

until pg_isready -U "${POSTGRES_USER}" -d "${POSTGRES_DB}"; do
    echo "Проверка базы данных..."
    sleep 1
done 

if ["${SKIP_MIGRATIONS}" = "true"]; then 
    echo "Пропускаю автоматическую миграцию (SKIP_MIGRATIONS=true)"
else 
    echo "Выполнение миграции..."
    alembic upgrade head 
fi

exec "$@"