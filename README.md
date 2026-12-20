Purpose
=======
This is a container image for building statically-linked C++ applications that use vcpkg (in manifest mode). It is intented for building minimalist (i.e. [FROM scratch](https://hub.docker.com/_/scratch)) multi-arch Docker containers.

This is similar in concept to https://github.com/gazzyt/alpine-build-vcpkg but uses cross compilers rather than native compilers running under emulation.

Currently supports:
* x64 Linux - for your development machine
* 64 bit ARM - for Raspberry PI 4 and later
* 32 bit ARM - for older Raspberry PIs

Software versions included
==========================
| Software  | Version    |
|-----------|------------|
| Ubuntu    | 26.04      |
| Buildroot | 2026.11    |
| Vcpkg     | 2026.10.16 |

To build and push the container
======================
```bash
docker build --no-cache -t <you>/raspi-crosscompile-vcpkg:0.1 --push .
```

To use the container
================================
See the `example` application for a working sample.
