# Dockerized Ubuntu Build Env (22.04)

Tiny Docker Compose setup for a reproducible Ubuntu 22.04 build environment. It mounts your project into `/work` and runs as a non-root user that can match your host UID/GID to avoid permission issues.

Add your build packages in the commented apt-get section of `Dockerfile`.

## Prerequisites

- Docker and Docker Compose Plugin
- macOS/Linux/Windows (WSL)

## Quick start

Optional: align container user with your host IDs to avoid root-owned files:

```sh
cp .env.sample .env
echo "BUILDER_UID=$(id -u)" >> .env
echo "BUILDER_GID=$(id -g)" >> .env
```

Build and use:

```sh
make up        # build + start
make shell     # open a bash shell inside the container
make down      # stop
make clean     # remove host build/ and out/
```

Extras:

```sh
make rebuild   # force rebuild without cache
make print-ids # show suggested BUILDER_UID/GID
```
