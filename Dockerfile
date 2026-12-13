# Start from the official Python 3.12 Docker image.
# Docker downloads a Linux image that already has Python 3.12 installed.
FROM python:3.12-slim

# Set the working directory inside the container.
# When Docker runs commands, it will first move into /app.
WORKDIR /app

# Copy all files and folders from your project
# (app.py, src, setup.py, requirements.txt, templates, static, etc.)
# into the container's /app directory.
COPY . .

# Install all Python dependencies listed in requirements.txt.
# Since your requirements.txt contains "-e .",
# setup.py must already exist inside /app.
RUN pip install --no-cache-dir -r requirements.txt

# Tell Docker that the application uses port 5000.
# This is documentation for Docker and helps when mapping ports.
EXPOSE 5000

# Command executed when the container starts.
# Runs your FastAPI application.
CMD ["python", "app.py"]