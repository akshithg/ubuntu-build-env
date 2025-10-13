FROM ubuntu:22.04

LABEL org.opencontainers.image.title="ubuntu-build-env" \
    org.opencontainers.image.description="Barebones Dockerized Ubuntu 22.04 build environment" \
    org.opencontainers.image.source="https://github.com/akshithg/ubuntu-build-env" \
    org.opencontainers.image.licenses="MIT"

# Noninteractive APT and locale
ENV DEBIAN_FRONTEND=noninteractive \
    TZ=UTC \
    LANG=C.UTF-8 \
    LC_ALL=C.UTF-8

SHELL ["/bin/bash", "-eo", "pipefail", "-c"]

# Build args to align container user with host UID/GID
ARG BUILDER_UID=1000
ARG BUILDER_GID=1000
ARG BUILDER_USER=builder
ARG BUILDER_GROUP=builder

# Create user and base folders (reuse existing GID if it already exists, e.g., macOS GID=20)
RUN set -eux && \
    if [ "${BUILDER_UID}" -eq 0 ] || [ "${BUILDER_GID}" -eq 0 ]; then \
        echo "Refusing to create user/group with UID/GID 0 for safety." >&2; \
        exit 1; \
    fi && \
    if getent group "${BUILDER_GID}" >/dev/null; then \
        echo "GID ${BUILDER_GID} exists, reusing existing group"; \
    else \
        groupadd -g "${BUILDER_GID}" "${BUILDER_GROUP}"; \
    fi && \
    useradd -m -u "${BUILDER_UID}" -g "${BUILDER_GID}" -s /bin/bash "${BUILDER_USER}" && \
    mkdir -p /work && \
    chown -R "${BUILDER_UID}:${BUILDER_GID}" /work

# Install your build dependencies here (intentionally left for you to fill in)
# RUN apt-get update && apt-get install -y --no-install-recommends \
#     # e.g. build-essential, gcc, g++, make, ninja-build, meson, cmake, pkg-config, flex, bison, libtool, autoconf, automake, python3, python3-pip, git, curl, wget \
#  && rm -rf /var/lib/apt/lists/*

# Standardized directories
ENV WORKDIR=/work
WORKDIR ${WORKDIR}

# Use non-root by default
USER ${BUILDER_USER}

CMD ["bash"]
