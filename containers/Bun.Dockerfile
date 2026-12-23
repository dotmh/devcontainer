ARG base=devcontainer
ARG base_version=14.1.0
FROM dotmh/${base}:${base_version}

LABEL org.opencontainers.image.source=https://github.com/dotmh/devcontainer
LABEL org.opencontainers.image.licenses=apache-2.0

COPY --from=oven/bun:1.2.22 /usr/local/bin/bun /usr/local/bin/bun
USER vscode
RUN sudo ln -s /usr/local/bin/bun /usr/local/bin/bunx
