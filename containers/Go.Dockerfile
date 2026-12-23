ARG base=devcontainer
ARG base_version=14.1.0
FROM dotmh/${base}:${base_version}

LABEL org.opencontainers.image.source=https://github.com/dotmh/devcontainer
LABEL org.opencontainers.image.licenses=apache-2.0

USER root
ADD --checksum=sha256:8920ea521bad8f6b7bc377b4824982e011c19af27df88a815e3586ea895f1b36 https://dl.google.com/go/go1.22.3.linux-amd64.tar.gz /tmp/go.tar.gz
RUN rm -rf /usr/local/go && tar -C /usr/local -xzf /tmp/go.tar.gz && rm /tmp/go.tar.gz
ENV PATH="/usr/local/go/bin:$PATH"
USER vscode
