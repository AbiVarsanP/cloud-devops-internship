# Stage 1: Builder
FROM python:3.12-slim AS builder

WORKDIR /build

# Install compiler tools and build ujson
RUN apt-get update && apt-get install -y --no-install-recommends build-essential \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
RUN pip install --no-cache-dir --no-binary=ujson --target=/install -r requirements.txt


# Stage 2: Runtime
FROM python:3.12-slim AS runtime

WORKDIR /app

# Copy only the installed Python package
COPY --from=builder /install /usr/local/lib/python3.12/site-packages

COPY app.py .

CMD ["python", "app.py"]