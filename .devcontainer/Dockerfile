FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04

ARG DEBIAN_FRONTEND=noninteractive
ENV PIPX_HOME=/opt/pipx
ENV PIPX_BIN_DIR=/usr/local/bin
ENV UV_INSTALL_DIR=/usr/local/bin
ENV UV_CACHE_DIR=/home/vscode/.cache/uv

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        dnsutils \
        gettext-base \
        jq \
        openssh-client \
        pipx \
        python3 \
        python3-venv \
        shellcheck \
        unzip

RUN mkdir -p \
        /home/vscode/.ansible/collections \
        /home/vscode/.ansible/tmp \
        /home/vscode/.codex \
        /home/vscode/.vscode-server/extensions \
    && chown -R vscode:vscode \
        /home/vscode/.ansible \
        /home/vscode/.codex \
        /home/vscode/.vscode-server

RUN curl -fsSL \
      "https://github.com/mikefarah/yq/releases/download/v4.45.4/yq_linux_amd64" \
      -o /usr/local/bin/yq \
    && chmod 0755 /usr/local/bin/yq

RUN curl -LsSf https://astral.sh/uv/install.sh | sh \
    && chmod 0755 /usr/local/bin/uv /usr/local/bin/uvx
