ARG base=devcontainer
ARG base_version=14.1.0
FROM dotmh/${base}:${base_version}

LABEL org.opencontainers.image.source=https://github.com/dotmh/devcontainer
LABEL org.opencontainers.image.licenses=apache-2.0

ARG EXTRA_NODE_VERSION=--lts
USER vscode
ENV SHELL=/bin/zsh
SHELL ["/bin/bash", "-c"]
ADD --chmod=0444 --checksum=sha256:8e45fa547f428e9196a5613efad3bfa4d4608b74ca870f930090598f5af5f643 https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh /tmp/nvm.sh
RUN PROFILE="$HOME/.zshrc" bash /tmp/nvm.sh && source "$HOME/.nvm/nvm.sh" && \
    nvm install "${EXTRA_NODE_VERSION}" && npm install --global --ignore-scripts pnpm@12.30.1
