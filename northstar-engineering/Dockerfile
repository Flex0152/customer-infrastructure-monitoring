FROM python:3.14-slim

WORKDIR /app

COPY src/ src/

COPY pyproject.toml .

RUN pip install --no-cache-dir .

EXPOSE 8000

CMD ["gunicorn", "--bind", "0.0.0.0:8000", "src.main:app"]
