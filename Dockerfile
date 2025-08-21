FROM ubuntu:22.04

# Noninteractive APT and locale
ENV DEBIAN_FRONTEND=noninteractive \
    TZ=UTC \
    LANG=C.UTF-8 \
    LC_ALL=C.UTF-8

# Build args to align container user with host UID/GID
ARG BUILDER_UID=1000
ARG BUILDER_GID=1000
ARG BUILDER_USER=builder
ARG BUILDER_GROUP=builder

# Create user and base folders
RUN set -eux; \
    groupadd -g "${BUILDER_GID}" "${BUILDER_GROUP}"; \
    useradd -m -u "${BUILDER_UID}" -g "${BUILDER_GID}" -s /bin/bash "${BUILDER_USER}"; \
    mkdir -p /work/src /work/build /work/out; \
    chown -R "${BUILDER_USER}:${BUILDER_GROUP}" /work

# Install your build dependencies here (intentionally left for you to fill in)
# RUN apt-get update && apt-get install -y --no-install-recommends \
#     # e.g. build-essential, gcc, g++, make, ninja-build, meson, cmake, pkg-config, flex, bison, libtool, autoconf, automake, python3, python3-pip, git, curl, wget \
#  && rm -rf /var/lib/apt/lists/*

# Standardized directories
ENV WORKDIR=/work \
    SRC_DIR=/work/src \
    BUILD_DIR=/work/build \
    OUT_DIR=/work/out
WORKDIR ${WORKDIR}

# Use non-root by default
USER ${BUILDER_USER}

CMD ["bash"]
