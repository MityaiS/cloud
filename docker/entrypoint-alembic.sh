#!/usr/bin/env bash 

set -e 

if [ "${SKIP_MIGRATIONS}" = "true" ]; then 
    echo "Пропускаю автоматическую миграцию (SKIP_MIGRATIONS=true)" 
else 
    echo "Выполнение миграции..." 
    alembic -c /app/alembic.ini upgrade head 
fi 

exec "$@"