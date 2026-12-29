FROM python:3.12-slim

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends \
    libpq5 \
    git \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
# CT ohne GPU: CPU-Torch zuerst, sonst zieht flair CUDA-Wheels (mehrere GB nvidia-*).
# Nach requirements erneut — pip kann torch beim Auflösen von flair ersetzen.
# presidio-anonymizer pinnt cryptography<49; CVE-Fix per force-reinstall auf 50.x
RUN pip install --no-cache-dir torch --index-url https://download.pytorch.org/whl/cpu \
    && pip install --no-cache-dir -r requirements.txt \
    && pip install --no-cache-dir torch --index-url https://download.pytorch.org/whl/cpu \
    && pip install --no-cache-dir --force-reinstall 'cryptography>=50.0.0,<51' \
    && python -m spacy download de_core_news_lg

COPY alembic.ini .
COPY alembic ./alembic
COPY app ./app
COPY scripts ./scripts

EXPOSE 8000

CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
