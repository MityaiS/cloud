FROM python:3.13-slim

RUN apt-get update && apt-get install -y --no-install-recommends postgresql-client \ && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt


COPY src ./
COPY config.py .


COPY docker/entrypoint-alembic.sh .
RUN chmod +x entrypoint-alembic.sh


ENTRYPOINT [ "./entrypoint-alembic.sh" ]
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]