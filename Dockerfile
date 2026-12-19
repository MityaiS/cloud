FROM python:3.13-slim

WORKDIR /app

# Копируем весь проект целиком
COPY . .

# Устанавливаем зависимости
RUN pip install --no-cache-dir -r requirements.txt

# Делаем скрипт исполняемым (если ещё не)
RUN chmod +x docker/entrypoint-alembic.sh

ENTRYPOINT [ "./docker/entrypoint-alembic.sh" ]
CMD ["uvicorn", "src.app.main:app", "--host", "0.0.0.0", "--port", "8000"]