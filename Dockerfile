# ==========================
# Stage 1: Base image setup
# ==========================
FROM python:3.9-slim

# Set environment variables
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Set working directory inside container
WORKDIR /app

# Copy requirements first (for caching)
COPY requirements.txt .

# Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# ==========================
# Stage 2: Application setup
# ==========================
# Copy the rest of the application code
COPY . .

# Ensure model directory exists
RUN mkdir -p static/models

# Expose Flask default port
EXPOSE 5000

# Run the Flask application
CMD ["python","app.py"]
