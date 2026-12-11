# Example Application
A very simple hello world application that uses one package from vcpkg. Used to demonstrate how to use the cross compilation container.

## Build the Example Application Binaries
Running the `raspi-build.sh` script will start the container and drop you into a shell with your source tree mounted. From there you can run cmake commands to configure and build the application.
The following example builds all the 3 variants:

```bash
./raspi-build.sh
cmake --preset x64-musl
cmake --build --preset x64-musl
cmake --preset arm64-musl
cmake --build --preset arm64-musl
cmake --preset armv7-musl
cmake --build --preset armv7-musl
exit
```

After building, exit the container and the built binaries will be in the build directories:
- build/arm64-musl/hello
- build/armv7-musl/hello
- build/x64-musl/hello

Being statically linked you can simply copy the hello file to the appropriate target platform and run it.

## Build the Example Application Container Images
The following steps show how to take the binaries we built in the previous section and use them to create a multi-arch container image.

### One Time Setup
If you have not previously setup a multi-arch docker builder then you will need to do this once:

```bash
docker buildx create --name multiarch-builder --driver docker-container
```

### Build Images Locally

```bash
docker buildx build --builder multiarch-builder --platform linux/amd64,linux/arm64,linux/arm/v7 --tag "<YOU>/hello:0.1" --load .
```

Once this succeeds you can inspect the tag locally by:
```bash
docker image ls --tree "<YOU>/hello:0.1"
```

You can run it by:
```bash
docker run -it --rm "<YOU>/hello:0.1"
```

### Build and Push Images to Docker Hub

```bash
docker buildx build --builder multiarch-builder --platform linux/amd64,linux/arm64,linux/arm/v7 --tag "<YOU>/hello:0.1" --push .
```

Once this succeeds you can inspect the tag by:
```bash
docker buildx imagetools inspect "<YOU>/hello:0.1"
```
