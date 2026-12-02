%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Time a Rust compilation in an image build
linkTitle: Rust build
description: Measure how long docker build takes to compile ripgrep with cargo build --release.
keywords: docker desktop, performance, benchmark, docker build, rust, cargo, cpu, ripgrep
@y
title: Time a Rust compilation in an image build
linkTitle: Rust build
description: Measure how long docker build takes to compile ripgrep with cargo build --release.
keywords: docker desktop, performance, benchmark, docker build, rust, cargo, cpu, ripgrep
@z

@x
This check runs a real compilation the way many Docker builds do: it copies a
source tree into an image and runs `cargo build --release`. Unlike the other
build checks, the work is mostly CPU time inside the engine's virtual machine, so
the result depends on the number and speed of the cores the engine has.
@y
This check runs a real compilation the way many Docker builds do: it copies a
source tree into an image and runs `cargo build --release`. Unlike the other
build checks, the work is mostly CPU time inside the engine's virtual machine, so
the result depends on the number and speed of the cores the engine has.
@z

@x
The program is `ripgrep` at a pinned commit, built with a pinned Rust image. The
result is the wall-clock time of the single `docker build` command on your
machine, with nothing cached.
@y
The program is `ripgrep` at a pinned commit, built with a pinned Rust image. The
result is the wall-clock time of the single `docker build` command on your
machine, with nothing cached.
@z

@x
For how durations are taken and how to repeat a check, see
[Performance checks](/manuals/desktop/features/vmm/performance-checks/_index.md).
@y
For how durations are taken and how to repeat a check, see
[Performance checks](/manuals/desktop/features/vmm/performance-checks/_index.md).
@z

@x
> [!WARNING]
>
> Step 3 runs `docker buildx prune -a -f`, which deletes your entire local build
> cache. Don't run this check on a machine where you need that cache.
@y
> [!WARNING]
>
> Step 3 runs `docker buildx prune -a -f`, which deletes your entire local build
> cache. Don't run this check on a machine where you need that cache.
@z

@x
## Set up
@y
## Set up
@z

@x
```console
$ mkdir -p ~/perfcheck/rust-build && cd ~/perfcheck/rust-build
@y
```console
$ mkdir -p ~/perfcheck/rust-build && cd ~/perfcheck/rust-build
@z

@x
$ git init --bare -q ripgrep-mirror.git
$ git -C ripgrep-mirror.git remote add origin https://github.com/BurntSushi/ripgrep.git
$ git -C ripgrep-mirror.git fetch -q --depth=1 origin 4649aa9700619f94cf9c66876e9549d83420e16c
$ git -C ripgrep-mirror.git update-ref refs/heads/pinned FETCH_HEAD
@y
$ git init --bare -q ripgrep-mirror.git
$ git -C ripgrep-mirror.git remote add origin https://github.com/BurntSushi/ripgrep.git
$ git -C ripgrep-mirror.git fetch -q --depth=1 origin 4649aa9700619f94cf9c66876e9549d83420e16c
$ git -C ripgrep-mirror.git update-ref refs/heads/pinned FETCH_HEAD
@z

@x
$ docker pull rust:1.83-slim-bookworm
```
@y
$ docker pull rust:1.83-slim-bookworm
```
@z

@x
Pulling the Rust image keeps its download out of the timed build.
@y
Pulling the Rust image keeps its download out of the timed build.
@z

@x
## Run the check
@y
## Run the check
@z

@x
1. Create a fresh checkout. This step isn't timed.
@y
1. Create a fresh checkout. This step isn't timed.
@z

@x
   ```console
   $ rm -rf fixture && mkdir fixture
   $ git clone -q --no-local --no-checkout ripgrep-mirror.git fixture/repo
   $ git -C fixture/repo checkout -q --detach 4649aa9700619f94cf9c66876e9549d83420e16c
   $ cd fixture/repo
   ```
@y
   ```console
   $ rm -rf fixture && mkdir fixture
   $ git clone -q --no-local --no-checkout ripgrep-mirror.git fixture/repo
   $ git -C fixture/repo checkout -q --detach 4649aa9700619f94cf9c66876e9549d83420e16c
   $ cd fixture/repo
   ```
@z

@x
2. Write the build file. The `# syntax=` line must be the first line.
@y
2. Write the build file. The `# syntax=` line must be the first line.
@z

@x
   ```console
   $ cat > Dockerfile.rust <<'EOF'
   # syntax=docker/dockerfile:1
   FROM rust:1.83-slim-bookworm
   WORKDIR /src
   COPY . .
   RUN cargo build --release --locked
   EOF
   ```
@y
   ```console
   $ cat > Dockerfile.rust <<'EOF'
   # syntax=docker/dockerfile:1
   FROM rust:1.83-slim-bookworm
   WORKDIR /src
   COPY . .
   RUN cargo build --release --locked
   EOF
   ```
@z

@x
3. Empty the build cache so the compilation has nothing to reuse. This step
   isn't timed.
@y
3. Empty the build cache so the compilation has nothing to reuse. This step
   isn't timed.
@z

@x
   ```console
   $ docker buildx prune -a -f
   ```
@y
   ```console
   $ docker buildx prune -a -f
   ```
@z

@x
4. Run the timed command:
@y
4. Run the timed command:
@z

@x
   ```console
   $ time docker build --no-cache --pull=false \
     -f Dockerfile.rust -t perfcheck-rust-build:ripgrep .
   ```
@y
   ```console
   $ time docker build --no-cache --pull=false \
     -f Dockerfile.rust -t perfcheck-rust-build:ripgrep .
   ```
@z

@x
   Record the elapsed time.
@y
   Record the elapsed time.
@z

@x
   Because the cache is empty and the build uses `--no-cache`, the build can
   fetch the small helper image named by the `# syntax=` line. Don't download it
   in advance. It's part of the cost of a build from nothing.
@y
   Because the cache is empty and the build uses `--no-cache`, the build can
   fetch the small helper image named by the `# syntax=` line. Don't download it
   in advance. It's part of the cost of a build from nothing.
@z

@x
5. Check that the run is valid. The compiler must have produced the program:
@y
5. Check that the run is valid. The compiler must have produced the program:
@z

@x
   ```console
   $ docker run --rm --entrypoint /src/target/release/rg perfcheck-rust-build:ripgrep --version
   ripgrep 14.1.1
   ```
@y
   ```console
   $ docker run --rm --entrypoint /src/target/release/rg perfcheck-rust-build:ripgrep --version
   ripgrep 14.1.1
   ```
@z

@x
6. Clean up:
@y
6. Clean up:
@z

@x
   ```console
   $ cd ../..
   $ rm -rf fixture
   ```
@y
   ```console
   $ cd ../..
   $ rm -rf fixture
   ```
@z
