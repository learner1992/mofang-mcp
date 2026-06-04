FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PYTHONPATH=/app/src

WORKDIR /app

COPY pyproject.toml ./
RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir "PyYAML>=6.0"

COPY main.py ./
COPY src ./src
COPY data ./data
COPY config ./config

EXPOSE 8000

CMD ["python", "main.py", "mcp-http", "--config", "/app/config/server.yaml"]
