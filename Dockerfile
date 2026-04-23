3FROM python:3.14-slim

WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y \
    gcc \
    && rm -rf /var/lib/apt/lists/*

# Copy dependency files
COPY pyproject.toml ./

# Install pip and dependencies
RUN pip install --no-cache-dir pip && \
    pip install --no-cache-dir -e .

# Copy application code
COPY api/ ./api/
COPY cli/ ./cli/
COPY config/ ./config/
COPY messaging/ ./messaging/
COPY providers/ ./providers/
COPY server.py ./

# Create directory for agent workspace
RUN mkdir -p /app/agent_workspace

# Expose port
EXPOSE 8082

# Run the server
CMD ["python", "-m", "uvicorn", "server:app", "--host", "0.0.0.0", "--port", "8082", "--timeout-graceful-shutdown", "5"]
