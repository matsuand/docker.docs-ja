%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Time many small file operations in a shared folder
linkTitle: Small files
description: Measure how long it takes to create, stat, read, and delete 10,000 small files in a folder shared from your machine.
keywords: docker desktop, performance, benchmark, file sharing, small files, virtiofs, bind mount
@y
title: Time many small file operations in a shared folder
linkTitle: Small files
description: Measure how long it takes to create, stat, read, and delete 10,000 small files in a folder shared from your machine.
keywords: docker desktop, performance, benchmark, file sharing, small files, virtiofs, bind mount
@z

@x
Installing dependencies, unpacking an archive, or running a code generator in
your project folder creates, checks, reads, and removes many small files through
the engine's file sharing. This check does the same in four steps on a folder
shared from your machine:
@y
Installing dependencies, unpacking an archive, or running a code generator in
your project folder creates, checks, reads, and removes many small files through
the engine's file sharing. This check does the same in four steps on a folder
shared from your machine:
@z

@x
1. Create 10 000 one-line files.
2. Look up the size of each file.
3. Read every file.
4. Delete every file.
@y
1. Create 10 000 one-line files.
2. Look up the size of each file.
3. Read every file.
4. Delete every file.
@z

@x
Each step runs in its own short-lived container with the folder shared in as
`-v "$PWD:/bind"`. The result is the wall-clock time of all four `docker run`
commands together on your machine, including container startup.
@y
Each step runs in its own short-lived container with the folder shared in as
`-v "$PWD:/bind"`. The result is the wall-clock time of all four `docker run`
commands together on your machine, including container startup.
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
Pull the image so its download stays out of the timing:
@y
Pull the image so its download stays out of the timing:
@z

@x
```console
$ mkdir -p ~/perfcheck/small-files && cd ~/perfcheck/small-files
@y
```console
$ mkdir -p ~/perfcheck/small-files && cd ~/perfcheck/small-files
@z

@x
$ docker pull alpine:3.24.1
```
@y
$ docker pull alpine:3.24.1
```
@z

@x
## Run the check
@y
## Run the check
@z

@x
1. Start from an empty shared folder. This step isn't timed.
@y
1. Start from an empty shared folder. This step isn't timed.
@z

@x
   ```console
   $ rm -rf shared && mkdir shared && cd shared
   ```
@y
   ```console
   $ rm -rf shared && mkdir shared && cd shared
   ```
@z

@x
2. Run the timed command:
@y
2. Run the timed command:
@z

@x
   ```console
   $ time (
     docker run --rm -v "$PWD:/bind" alpine:3.24.1 sh -c 'cd /bind && i=1; while [ $i -le 10000 ]; do echo $i > f$i; i=$((i+1)); done' &&
     docker run --rm -v "$PWD:/bind" alpine:3.24.1 sh -c 'find /bind -type f -exec stat -c "%s" {} + > /dev/null' &&
     docker run --rm -v "$PWD:/bind" alpine:3.24.1 sh -c 'find /bind -type f -exec cat {} + > /dev/null' &&
     docker run --rm -v "$PWD:/bind" alpine:3.24.1 sh -c 'find /bind -type f -delete'
   )
   ```
@y
   ```console
   $ time (
     docker run --rm -v "$PWD:/bind" alpine:3.24.1 sh -c 'cd /bind && i=1; while [ $i -le 10000 ]; do echo $i > f$i; i=$((i+1)); done' &&
     docker run --rm -v "$PWD:/bind" alpine:3.24.1 sh -c 'find /bind -type f -exec stat -c "%s" {} + > /dev/null' &&
     docker run --rm -v "$PWD:/bind" alpine:3.24.1 sh -c 'find /bind -type f -exec cat {} + > /dev/null' &&
     docker run --rm -v "$PWD:/bind" alpine:3.24.1 sh -c 'find /bind -type f -delete'
   )
   ```
@z

@x
   Record the elapsed time.
@y
   Record the elapsed time.
@z

@x
3. Check that the run is valid. The timed block must finish without an error,
   and the last step must have removed every file:
@y
3. Check that the run is valid. The timed block must finish without an error,
   and the last step must have removed every file:
@z

@x
   ```console
   $ ls -A | wc -l
   0
   ```
@y
   ```console
   $ ls -A | wc -l
   0
   ```
@z

@x
4. Clean up:
@y
4. Clean up:
@z

@x
   ```console
   $ cd ..
   $ rm -rf shared
   ```
@y
   ```console
   $ cd ..
   $ rm -rf shared
   ```
@z
