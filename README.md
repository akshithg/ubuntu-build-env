# Dockerized Ubuntu Build Env

## Ubuntu 22.04 build env

Docker Compose environment for building tools like QEMU and the Linux kernel. Add your packages in the commented apt-get section of `Dockerfile`.

Inside the container:

- /work/src — sources
- /work/build — build tree
- /work/out — artifacts

Quick start:

```sh
cp .env.sample .env    # optional
make up                # build + start
make shell             # open a shell
make down              # stop
make clean             # remove host build/ and out/
```

Mounts (host -> container):

- ./src -> /work/src
- ./build -> /work/build
- ./out -> /work/out
