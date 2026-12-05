#!/bin/sh
set -eu

exec docker run --rm -it \
    --user "$(id -u):$(id -g)" \
    --group-add 20000 \
    --env HOME=/tmp \
    --mount "type=bind,src=$(pwd -P),dst=/build" \
    --workdir /build \
    gazzyt/raspi-crosscompile-vcpkg:0.1 sh
