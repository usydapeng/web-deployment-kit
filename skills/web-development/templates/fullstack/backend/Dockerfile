FROM python:3.13-slim AS base
WORKDIR /app
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1
COPY requirements.txt .
RUN --mount=type=cache,target=/root/.cache/pip pip install -r requirements.txt

FROM base AS test
COPY requirements-test.txt .
RUN --mount=type=cache,target=/root/.cache/pip pip install -r requirements-test.txt
COPY main.py .
COPY tests/ tests/
CMD ["python", "-m", "pytest", "-q"]

FROM base AS runtime
COPY main.py .
USER 65534
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
