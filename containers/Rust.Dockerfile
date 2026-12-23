ARG base=devcontainer
ARG base_version=14.1.0
FROM dotmh/${base}:${base_version}

LABEL org.opencontainers.image.source=https://github.com/dotmh/devcontainer
LABEL org.opencontainers.image.licenses=apache-2.0

USER vscode
ENV PATH="/home/vscode/.cargo/bin:$PATH"
ADD --chmod=0444 --checksum=sha256:ebecdaf415e016c8f33721c5f8fddcd6bfb50e35a571113ff581baa9de4283a1 https://sh.rustup.rs/ /tmp/rustup.sh
RUN sh /tmp/rustup.sh -y --no-modify-path --profile minimal --default-toolchain stable
