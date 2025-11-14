# syntax=docker/dockerfile:1
FROM python:3.11-slim

# Set work directory
WORKDIR /app

# Install system dependencies (if needed)
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# Copy project files
COPY . /app

# Install Python dependencies
RUN pip install --upgrade pip setuptools wheel \
    && pip install "langgraph-cli[inmem]" \
    && pip install -e .[dev]

# Expose default port (adjust if needed)
EXPOSE 8000

# Default command (can be overridden by docker-compose)
CMD ["langgraph", "dev"]
