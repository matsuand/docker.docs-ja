%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Time random writes to a large file in a container
linkTitle: Random writes, container
description: Measure how long 25,000 random 4 KB writes to a 512 MB file take on a container's own storage.
keywords: docker desktop, performance, benchmark, fio, container storage, random write
@y
title: Time random writes to a large file in a container
linkTitle: Random writes, container
description: Measure how long 25,000 random 4 KB writes to a 512 MB file take on a container's own storage.
keywords: docker desktop, performance, benchmark, fio, container storage, random write
@z

@x
A database or cache inside a container updates small pieces of its files in no
particular order. This check makes 25 000 writes of 4 KB each at random
locations in a 512 MB file on the container's own storage, using `fio`. The
writes aren't forced to disk one at a time, which matches how most applications
write.
@y
A database or cache inside a container updates small pieces of its files in no
particular order. This check makes 25 000 writes of 4 KB each at random
locations in a 512 MB file on the container's own storage, using `fio`. The
writes aren't forced to disk one at a time, which matches how most applications
write.
@z

@x
The result is the wall-clock time of the single `docker run` command on your
machine, including the time `fio` takes to create the file.
@y
The result is the wall-clock time of the single `docker run` command on your
machine, including the time `fio` takes to create the file.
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
$ mkdir -p ~/perfcheck/randwrite-container && cd ~/perfcheck/randwrite-container
@y
```console
$ mkdir -p ~/perfcheck/randwrite-container && cd ~/perfcheck/randwrite-container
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
     fio --name=randwrite --filename=/tmp/test.img --rw=randwrite --bs=4k \
         --ioengine=psync --number_ios=25000 --size=512M --invalidate=1
   ```
@y
   ```console
   $ time docker run --rm perfcheck/fio:3.41 \
     fio --name=randwrite --filename=/tmp/test.img --rw=randwrite --bs=4k \
         --ioengine=psync --number_ios=25000 --size=512M --invalidate=1
   ```
@z

@x
   Record the elapsed time.
@y
   Record the elapsed time.
@z

@x
2. Check that the run is valid. The `issued rwts:` line must start with
   `total=0,25000,0`: no reads and 25 000 writes. Docker removes the container
   and its file when it exits, so there's nothing to clean up.
@y
2. Check that the run is valid. The `issued rwts:` line must start with
   `total=0,25000,0`: no reads and 25 000 writes. Docker removes the container
   and its file when it exits, so there's nothing to clean up.
@z
