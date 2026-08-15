FROM python:3.12-slim

WORKDIR /app

# Install Node.js and Chromium dependencies
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    curl \
    ca-certificates \
    build-essential \
    libgbm1 \
    libgtk-3-0 \
    libasound2 \
    libxss1 \
    xvfb \
    && curl -fsSL https://deb.nodesource.com/setup_20.x | bash - \
    && apt-get install -y --no-install-recommends nodejs \
    && rm -rf /var/lib/apt/lists/*

# Copy Python dependencies
COPY requirements.txt .

# Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy project
COPY . .

# Initialize Robot Framework Browser / Playwright
RUN rfbrowser init

# Create result directories
RUN mkdir -p results allure-results allure-report

# Execute Robot Framework tests
CMD ["python", "-m", "robot", "-d", "results", "tests"]
