FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04

LABEL org.opencontainers.image.source=https://github.com/dotmh/devcontainer
LABEL org.opencontainers.image.licenses=apache-2.0

RUN apt-get update && \
    DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends zsh gpg eza bat && \
    rm -rf /var/lib/apt/lists/* && \
    chsh -s /bin/zsh vscode

ADD --checksum=sha256:678efc1cfbd5fa5a88375daa7e2f3864a049d6d63a0296df925a2ae5f516cb56 https://github.com/casey/just/releases/download/1.42.4/just-1.42.4-x86_64-unknown-linux-musl.tar.gz /tmp/just.tar.gz
RUN tar -C /usr/local/bin -xzf /tmp/just.tar.gz just && rm /tmp/just.tar.gz

USER vscode
SHELL ["/bin/zsh", "-c"]
RUN cat <<EOL >> "$HOME/.zshrc"
echo "Starting ....."
alias cat="batcat -P"
alias ls="eza"
EOL
