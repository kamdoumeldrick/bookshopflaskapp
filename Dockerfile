# Use official Python base image
FROM python:3.11-slim

# Install git so we can clone the repository
RUN apt-get update && apt-get install -y --no-install-recommends git \
    && rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /app

# Clone the Flask application from GitHub
RUN git clone https://github.com/achbrandon/bookshopflaskapp.git .

# Install dependencies
RUN pip3 install --no-cache-dir -r requirements.txt

# Expose port 5000 for Flask
EXPOSE 5000

# Set environment variable so Flask knows what to run
ENV FLASK_APP=app.py

# Start Flask server
CMD ["flask", "run", "--host=0.0.0.0", "--port=5000"]

