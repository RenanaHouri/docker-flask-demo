# 1. Downloads/uses the Python base image
FROM python:3.15-slim

# 2. Creates and selects /app as a working directory inside the container
WORKDIR /app

# 3. Copy dependency file
COPY requirements.txt .

# 4. Install dependencies (Flask) during the build
RUN pip install --no-cache-dir -r requirements.txt

# 5. Copies our Python application
COPY app.py .

# Create a dedicated non-root user
RUN useradd --create-home appuser \
    && chown -R appuser:appuser /app

# Give the application directory to appuser
RUN chown -R appuser:appuser /app

# Switch to non-oot user
USER appuser

# 6. Document the application port
EXPOSE 5000

# 7. Default startup command, starts Flask when the container runs
CMD ["python", "app.py"]