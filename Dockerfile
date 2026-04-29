FROM python:3.14-slim

LABEL org.opencontainers.image.description="This is a custom Python Image to learn and practice Data Science."

ARG TAG=development

# System dependencies
RUN apt-get update && \
    apt-get install -y \
    curl \
    unzip \
    ca-certificates \
    jq && \ 
    rm -rf /var/lib/apt/lists/*

# Install uv
RUN curl -Ls https://astral.sh/uv/install.sh | UV_INSTALL_DIR=/usr/local/bin bash

# Set uv cache dir to be inside container directory to enable hardlinks
ENV UV_CACHE_DIR=/workspace/.uv-cache

# Installing Bitwarden Secrets Manager CLI (bws)
RUN curl -LO https://github.com/bitwarden/sdk-sm/releases/download/bws-v1.0.0/bws-x86_64-unknown-linux-gnu-1.0.0.zip && \
    unzip bws-x86_64-unknown-linux-gnu-1.0.0.zip -d /usr/local/bin/ && \
    chmod +x /usr/local/bin/bws && \
    rm -f bws-x86_64-unknown-linux-gnu-1.0.0.zip

# Set working directory
WORKDIR /workspace

# Copy project files
# COPY entrypoint.sh /entrypoint.sh
# RUN chmod +x /entrypoint.sh

# ENTRYPOINT ["/entrypoint.sh"]
CMD ["bash", "-c", "uv sync && bash"]