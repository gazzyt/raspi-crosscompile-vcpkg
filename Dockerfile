ARG UBUNTU_TAG=26.04
ARG VCPKG_TAG=2026.10.16
ARG BUILDROOT_TAG=2026.08.2

FROM ubuntu:${UBUNTU_TAG} AS build
ARG BUILDROOT_TAG
LABEL description="Build container for cross-compilers"
RUN apt-get update && apt-get install -y \
    build-essential \
    wget \
    curl \
    file \
    cpio \
    rsync \
    unzip \
    bc
WORKDIR /build
RUN wget https://buildroot.org/downloads/buildroot-${BUILDROOT_TAG}.tar.xz && \
    tar -xJf buildroot-${BUILDROOT_TAG}.tar.xz

COPY ./config/arm64-musl/.config /build/buildroot-${BUILDROOT_TAG}/build/arm64-musl/.config
COPY ./config/armv7-musl/.config /build/buildroot-${BUILDROOT_TAG}/build/armv7-musl/.config
COPY ./config/x64-musl/.config /build/buildroot-${BUILDROOT_TAG}/build/x64-musl/.config
WORKDIR /build/buildroot-${BUILDROOT_TAG}
RUN make O=build/arm64-musl
RUN make O=build/arm64-musl prepare-sdk
RUN make O=build/armv7-musl
RUN make O=build/armv7-musl prepare-sdk
RUN make O=build/x64-musl
RUN make O=build/x64-musl prepare-sdk
RUN mkdir -p /opt/toolchains \
    && cp -a ./build/arm64-musl/host /opt/toolchains/arm64-musl \
    && /opt/toolchains/arm64-musl/relocate-sdk.sh \
    && cp -a ./build/armv7-musl/host /opt/toolchains/armv7-musl \
    && /opt/toolchains/armv7-musl/relocate-sdk.sh \
    && cp -a ./build/x64-musl/host /opt/toolchains/x64-musl \
    && /opt/toolchains/x64-musl/relocate-sdk.sh

FROM ubuntu:${UBUNTU_TAG} AS runtime
ARG VCPKG_TAG
LABEL description="Runtime container for cross-compilers"
RUN apt-get update && apt-get install -y \
    cmake \
    git \
    curl \
    zip \
    unzip \
    tar \
    ninja-build \
    pkg-config \
    build-essential
WORKDIR /opt
RUN git clone --branch ${VCPKG_TAG} https://github.com/microsoft/vcpkg.git
WORKDIR /opt/vcpkg
ENV VCPKG_ROOT=/opt/vcpkg
RUN ./bootstrap-vcpkg.sh
RUN groupadd --gid 20000 vcpkg \
    && chgrp -R vcpkg /opt/vcpkg \
    && chmod -R g+rwX /opt/vcpkg
RUN mkdir /build
COPY --from=build /opt/toolchains/ /opt/toolchains/
