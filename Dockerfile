# Use Node 24 as base
FROM node:24-bookworm-slim

# Install system dependencies
RUN apt-get update && apt-get install -y \
    git \
    curl \
    ca-certificates \
    python3 \
    make \
    g++ \
    && rm -rf /var/lib/apt/lists/*

# Install Github Copilot CLI globally
RUN npm install -g @github/copilot

# Set working directory
WORKDIR /app

# Clone Open Design repository
RUN git clone https://github.com/nexu-io/open-design.git .

# Enable corepack and install dependencies
RUN corepack enable && pnpm install

# Expose ports
# daemon-port: 7457, web-port: 5175
EXPOSE 7457 5175

# Set environment variables
ENV GITHUB_TOKEN=""

# Copy and prepare entrypoint script
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

# Use the entrypoint script to handle binding modifications and start the app
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
