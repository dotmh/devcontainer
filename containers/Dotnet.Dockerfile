ARG base=devcontainer
ARG base_version=14.1.0
FROM dotmh/${base}:${base_version}

LABEL org.opencontainers.image.source=https://github.com/dotmh/devcontainer
LABEL org.opencontainers.image.licenses=apache-2.0

ARG version=LTS
USER vscode
ENV PATH="/home/vscode/.dotnet:$PATH"
ADD --chmod=0444 --checksum=sha256:082f7685e156738a1b2e2ed8381a621870d4ce8e8c59278034556f05c186eb2e https://builds.dotnet.microsoft.com/dotnet/scripts/v1/dotnet-install.sh /tmp/dotnet-install.sh
RUN bash /tmp/dotnet-install.sh --channel "${version}"
