FROM python:3.13-slim
WORKDIR /src

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt


COPY ./src ./src
COPY config.py .


COPY docker/entrypoint-alembic.sh /entrypoint.sh
RUN chmod +x entrypoint.sh


ENTRYPOINT [ "/entrypoint.sh" ]
CMD ["uvicorn", "src.app.main:app", "--host", "0.0.0.0", "--port", "8000"]