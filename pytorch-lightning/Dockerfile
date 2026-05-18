FROM python:3.11

WORKDIR /app

COPY codebase /app/pytorch-lightning

RUN pip install --no-cache-dir "setuptools<81" wheel
RUN pip install --no-cache-dir --no-build-isolation -e "/app/pytorch-lightning[extra]"
# Re-register our editable install's CLI entry points after extras may have pulled in newer lightning from PyPI
RUN pip install --no-build-isolation --no-cache-dir --no-deps -e "/app/pytorch-lightning"
# Pin uvicorn — 0.36.0 removed setup_event_loop which lightning/app/core/api.py:429 calls directly
RUN pip install --no-cache-dir "uvicorn<0.36"

COPY app.py /app/app.py
COPY start_server.py /app/start_server.py

ENV LIGHTNING_APP_STATE_URL=http://0.0.0.0

CMD ["python", "/app/start_server.py"]
