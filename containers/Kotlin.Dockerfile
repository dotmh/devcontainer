ARG base=devcontainer
ARG base_version=14.1.0
FROM dotmh/${base}:${base_version}

LABEL org.opencontainers.image.source=https://github.com/dotmh/devcontainer
LABEL org.opencontainers.image.licenses=apache-2.0

USER vscode
SHELL ["/bin/bash", "-c"]
ADD --chmod=0444 --checksum=sha256:173d7cba7097304b953ef5156625707c76f748ccdc2dfcaf65edadfd6c04aa4a https://get.sdkman.io/ /tmp/sdkman.sh
RUN bash /tmp/sdkman.sh && source "$HOME/.sdkman/bin/sdkman-init.sh" && \
    sdk install kotlin && sdk install kscript
