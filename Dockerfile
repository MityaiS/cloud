FROM python:3.13-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt


COPY src ./
COPY alembic.ini ./
COPY config.py .


COPY docker/entrypoint-alembic.sh .
RUN chmod +x entrypoint-alembic.sh


ENTRYPOINT [ "./entrypoint-alembic.sh" ]
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]