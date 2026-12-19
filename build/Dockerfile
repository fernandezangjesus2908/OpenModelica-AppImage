FROM ubuntu:22.04

ARG DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
        ca-certificates curl gnupg xz-utils patchelf file binutils \
        desktop-file-utils python3 \
    && curl -fsSL https://build.openmodelica.org/apt/openmodelica.asc \
        | gpg --dearmor -o /usr/share/keyrings/openmodelica-keyring.gpg \
    && echo "deb [signed-by=/usr/share/keyrings/openmodelica-keyring.gpg] https://build.openmodelica.org/apt jammy release" \
        > /etc/apt/sources.list.d/openmodelica.list \
    && apt-get update \
    && apt-get install -y --no-install-recommends openmodelica omlibrary \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /work
