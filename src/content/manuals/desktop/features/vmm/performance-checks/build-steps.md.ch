%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Time the per-step cost of an image build
linkTitle: Build with 20 steps
description: Measure the fixed cost of each Dockerfile instruction by timing a one-line build and a 20-step build.
keywords: docker desktop, performance, benchmark, docker build, buildkit, dockerfile, layers
@y
title: Time the per-step cost of an image build
linkTitle: Build with 20 steps
description: Measure the fixed cost of each Dockerfile instruction by timing a one-line build and a 20-step build.
keywords: docker desktop, performance, benchmark, docker build, buildkit, dockerfile, layers
@z

@x
Each Dockerfile instruction makes the builder start a container, run a command,
and save the result as a layer. This check measures that fixed cost per
instruction by timing two builds and subtracting:
@y
Each Dockerfile instruction makes the builder start a container, run a command,
and save the result as a layer. This check measures that fixed cost per
instruction by timing two builds and subtracting:
@z

@x
```text
(20-step build - one-line build) / 20
```
@y
```text
(20-step build - one-line build) / 20
```
@z

@x
The first build is a single `FROM` line. Its duration is the fixed cost of
starting the builder, preparing the base image, and writing the image. The
second build adds 20 instructions that each write a tiny file. Subtracting the
first duration from the second and dividing by 20 removes the fixed costs.
@y
The first build is a single `FROM` line. Its duration is the fixed cost of
starting the builder, preparing the base image, and writing the image. The
second build adds 20 instructions that each write a tiny file. Subtracting the
first duration from the second and dividing by 20 removes the fixed costs.
@z

@x
Both builds start from an empty build cache. Each duration is the wall-clock time
of a `docker build` command on your machine. Each pair of builds gives one
result.
@y
Both builds start from an empty build cache. Each duration is the wall-clock time
of a `docker build` command on your machine. Each pair of builds gives one
result.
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
> This check runs `docker buildx prune --all --force`, which deletes your entire
> local build cache. Don't run it on a machine where you need that cache.
@y
> [!WARNING]
>
> This check runs `docker buildx prune --all --force`, which deletes your entire
> local build cache. Don't run it on a machine where you need that cache.
@z

@x
## Set up
@y
## Set up
@z

@x
```console
$ mkdir -p ~/perfcheck/twenty-steps && cd ~/perfcheck/twenty-steps
@y
```console
$ mkdir -p ~/perfcheck/twenty-steps && cd ~/perfcheck/twenty-steps
@z

@x
$ printf 'FROM alpine:3.24\n' > Dockerfile.baseline
@y
$ printf 'FROM alpine:3.24\n' > Dockerfile.baseline
@z

@x
$ printf 'FROM alpine:3.24\n' > Dockerfile.twentysteps
$ i=1
$ while [ "$i" -le 20 ]; do
  printf 'RUN mkdir -p /steps && printf "%02d" > /steps/%02d\n' "$i" "$i" >> Dockerfile.twentysteps
  i=$((i + 1))
done
@y
$ printf 'FROM alpine:3.24\n' > Dockerfile.twentysteps
$ i=1
$ while [ "$i" -le 20 ]; do
  printf 'RUN mkdir -p /steps && printf "%02d" > /steps/%02d\n' "$i" "$i" >> Dockerfile.twentysteps
  i=$((i + 1))
done
@z

@x
$ printf 'Dockerfile.baseline\nDockerfile.twentysteps\n.dockerignore\n' > .dockerignore
@y
$ printf 'Dockerfile.baseline\nDockerfile.twentysteps\n.dockerignore\n' > .dockerignore
@z

@x
$ docker pull alpine:3.24
```
@y
$ docker pull alpine:3.24
```
@z

@x
Pulling the base image keeps its download out of both timed builds. Stay in this
directory for the runs.
@y
Pulling the base image keeps its download out of both timed builds. Stay in this
directory for the runs.
@z

@x
Confirm that `Dockerfile.twentysteps` has exactly 20 `RUN` lines:
@y
Confirm that `Dockerfile.twentysteps` has exactly 20 `RUN` lines:
@z

@x
```console
$ grep -c '^RUN ' Dockerfile.twentysteps
20
```
@y
```console
$ grep -c '^RUN ' Dockerfile.twentysteps
20
```
@z

@x
## Run the check
@y
## Run the check
@z

@x
1. Remove the previous images and empty the build cache. This step isn't timed.
   On the first run, the removal reports `No such image`. That is expected.
@y
1. Remove the previous images and empty the build cache. This step isn't timed.
   On the first run, the removal reports `No such image`. That is expected.
@z

@x
   ```console
   $ docker image rm --force perfcheck/twenty-baseline:current perfcheck/twenty-steps:current
   $ docker buildx prune --all --force
   ```
@y
   ```console
   $ docker image rm --force perfcheck/twenty-baseline:current perfcheck/twenty-steps:current
   $ docker buildx prune --all --force
   ```
@z

@x
2. Time the one-line build:
@y
2. Time the one-line build:
@z

@x
   ```console
   $ time docker build --pull=false --progress=plain \
     -f Dockerfile.baseline -t perfcheck/twenty-baseline:current .
   ```
@y
   ```console
   $ time docker build --pull=false --progress=plain \
     -f Dockerfile.baseline -t perfcheck/twenty-baseline:current .
   ```
@z

@x
3. Remove that image and empty the build cache again, so the second build also
   starts with nothing. This step isn't timed.
@y
3. Remove that image and empty the build cache again, so the second build also
   starts with nothing. This step isn't timed.
@z

@x
   ```console
   $ docker image rm --force perfcheck/twenty-baseline:current
   $ docker buildx prune --all --force
   ```
@y
   ```console
   $ docker image rm --force perfcheck/twenty-baseline:current
   $ docker buildx prune --all --force
   ```
@z

@x
4. Time the 20-step build:
@y
4. Time the 20-step build:
@z

@x
   ```console
   $ time docker build --pull=false --progress=plain \
     -f Dockerfile.twentysteps -t perfcheck/twenty-steps:current .
   ```
@y
   ```console
   $ time docker build --pull=false --progress=plain \
     -f Dockerfile.twentysteps -t perfcheck/twenty-steps:current .
   ```
@z

@x
5. Check that the run is valid, then clean up:
@y
5. Check that the run is valid, then clean up:
@z

@x
   ```console
   $ docker image inspect --format '{{.Id}}' perfcheck/twenty-steps:current
   $ docker image rm --force perfcheck/twenty-steps:current
   ```
@y
   ```console
   $ docker image inspect --format '{{.Id}}' perfcheck/twenty-steps:current
   $ docker image rm --force perfcheck/twenty-steps:current
   ```
@z

@x
6. Calculate the result in milliseconds:
@y
6. Calculate the result in milliseconds:
@z

@x
   ```text
   (step 4 duration - step 2 duration) / 20
   ```
@y
   ```text
   (step 4 duration - step 2 duration) / 20
   ```
@z

@x
   A negative result means something went wrong, most often that the base image
   downloaded during a timed build.
@y
   A negative result means something went wrong, most often that the base image
   downloaded during a timed build.
@z

@x
Calculate the result once for each pair of builds. Don't average several builds
and divide once.
@y
Calculate the result once for each pair of builds. Don't average several builds
and divide once.
@z
