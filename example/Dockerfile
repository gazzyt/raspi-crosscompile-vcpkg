FROM scratch AS amd64
COPY --chmod=0755 build/x64-musl/hello /hello

FROM scratch AS arm64
COPY --chmod=0755 build/arm64-musl/hello /hello

FROM scratch AS arm
COPY --chmod=0755 build/armv7-musl/hello /hello

FROM ${TARGETARCH} AS final
ENTRYPOINT ["/hello"]
