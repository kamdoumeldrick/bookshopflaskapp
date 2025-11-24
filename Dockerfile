# Use a generic Linux base image (Ubuntu)
FROM ubuntu:22.04

# Avoid interactive prompts during package install
ENV DEBIAN_FRONTEND=noninteractive

# Update packages and install Python, pip, and git
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        python3 \
        python3-pip \
        git && \
    rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /app

# Clone the Flask app from GitHub
RUN git clone https://github.com/achbrandon/bookshopflaskapp.git .

# Install Python dependencies
RUN pip3 install --no-cache-dir -r requirements.txt

# Set Flask app entry point (adjust if your main file is different)
ENV FLASK_APP=app.py

# Expose port 5000
EXPOSE 5000

# Run the Flask app
CMD ["flask", "run", "--host=0.0.0.0", "--port=5000"]

