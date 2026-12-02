%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Time random reads from a large file in a container
linkTitle: Random reads, container
description: Measure how long 25,000 random 4 KB reads from a 1 GB file take on a container's own storage.
keywords: docker desktop, performance, benchmark, fio, container storage, random read
@y
title: Time random reads from a large file in a container
linkTitle: Random reads, container
description: Measure how long 25,000 random 4 KB reads from a 1 GB file take on a container's own storage.
keywords: docker desktop, performance, benchmark, fio, container storage, random read
@z

@x
This check makes the same random reads as [random reads in a shared
folder](random-read-shared.md), but on the container's own storage. It
represents a database or cache that keeps its data inside the container. `fio`
writes a 1 GB file, then makes 25 000 reads of 4 KB each at random locations.
@y
This check makes the same random reads as [random reads in a shared
folder](random-read-shared.md), but on the container's own storage. It
represents a database or cache that keeps its data inside the container. `fio`
writes a 1 GB file, then makes 25 000 reads of 4 KB each at random locations.
@z

@x
Writing the file is part of the timed command, as it was for the published
number. The result is the wall-clock time of the single `docker run` command on
your machine.
@y
Writing the file is part of the timed command, as it was for the published
number. The result is the wall-clock time of the single `docker run` command on
your machine.
@z

@x
For how durations are taken and how to repeat a check, see
[Performance checks](/manuals/desktop/features/vmm/performance-checks/_index.md).
@y
For how durations are taken and how to repeat a check, see
[Performance checks](/manuals/desktop/features/vmm/performance-checks/_index.md).
@z

@x
## Set up
@y
## Set up
@z

@x
```console
$ mkdir -p ~/perfcheck/randread-container && cd ~/perfcheck/randread-container
@y
```console
$ mkdir -p ~/perfcheck/randread-container && cd ~/perfcheck/randread-container
@z

@x
$ printf 'FROM alpine:3.24.1\nRUN apk add --no-cache fio=~3.41\n' | docker build -t perfcheck/fio:3.41 -
@y
$ printf 'FROM alpine:3.24.1\nRUN apk add --no-cache fio=~3.41\n' | docker build -t perfcheck/fio:3.41 -
@z

@x
$ docker run --rm perfcheck/fio:3.41 fio --version
fio-3.41
```
@y
$ docker run --rm perfcheck/fio:3.41 fio --version
fio-3.41
```
@z

@x
## Run the check
@y
## Run the check
@z

@x
1. Run the timed command:
@y
1. Run the timed command:
@z

@x
   ```console
   $ time docker run --rm perfcheck/fio:3.41 \
     fio --name=randread --filename=/tmp/test.img --rw=randread --bs=4k \
         --ioengine=psync --number_ios=25000 --size=1G --invalidate=1
   ```
@y
   ```console
   $ time docker run --rm perfcheck/fio:3.41 \
     fio --name=randread --filename=/tmp/test.img --rw=randread --bs=4k \
         --ioengine=psync --number_ios=25000 --size=1G --invalidate=1
   ```
@z

@x
   Record the elapsed time.
@y
   Record the elapsed time.
@z

@x
2. Check that the run is valid. The `issued rwts:` line must start with
   `total=25000,0,0`. Docker removes the container and its file when it exits,
   so there's nothing to clean up.
@y
2. Check that the run is valid. The `issued rwts:` line must start with
   `total=25000,0,0`. Docker removes the container and its file when it exits,
   so there's nothing to clean up.
@z
