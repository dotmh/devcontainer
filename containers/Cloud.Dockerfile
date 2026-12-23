ARG base=devcontainer
ARG base_version=14.1.0
FROM dotmh/${base}:${base_version}

LABEL org.opencontainers.image.source=https://github.com/dotmh/devcontainer
LABEL org.opencontainers.image.licenses=apache-2.0

COPY --from=amazon/aws-cli:2.27.49 /usr/local/aws-cli /usr/local/aws-cli
USER root
ADD --checksum=sha256:1df7d66b79352bab45388511079f74987568672a8ed6395053a050b61f6c5430 https://apt.releases.hashicorp.com/gpg /tmp/hashicorp.asc
ADD --checksum=sha256:3b446029be7ef00cbf2d0a8dc98b60215cf8f77bd79224d643dae72d8a8ed740 https://github.com/digitalocean/doctl/releases/download/v1.110.0/doctl-1.110.0-linux-amd64.tar.gz /tmp/doctl.tar.gz
RUN gpg --dearmor -o /usr/share/keyrings/hashicorp.gpg /tmp/hashicorp.asc && \
    echo "deb [signed-by=/usr/share/keyrings/hashicorp.gpg] https://apt.releases.hashicorp.com noble main" > /etc/apt/sources.list.d/hashicorp.list && \
    apt-get update && apt-get install -y --no-install-recommends terraform packer && \
    ln -s /usr/local/aws-cli/v2/current/bin/aws /usr/local/bin/aws && \
    tar -C /usr/local/bin -xzf /tmp/doctl.tar.gz doctl && \
    rm -rf /var/lib/apt/lists/* /tmp/doctl.tar.gz /tmp/hashicorp.asc
USER vscode
