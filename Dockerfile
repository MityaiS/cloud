FROM python:3.13-slim

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt


COPY src/. .
COPY config.py .


COPY docker/entrypoint-alembic.sh .
RUN chmod +x docker/entrypoint-alembic.sh


ENTRYPOINT [ "docker/entrypoint-alembic.sh" ]
CMD ["uvicorn", "src.app.main:app", "--host", "0.0.0.0", "--port", "8000"]