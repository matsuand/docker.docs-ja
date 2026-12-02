%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Measure random reads and writes in a shared folder
linkTitle: Random I/O, shared folder
description: Measure random read and write throughput on a folder shared from your machine with stress-ng.
keywords: docker desktop, performance, benchmark, stress-ng, file sharing, virtiofs, bind mount, io
@y
title: Measure random reads and writes in a shared folder
linkTitle: Random I/O, shared folder
description: Measure random read and write throughput on a folder shared from your machine with stress-ng.
keywords: docker desktop, performance, benchmark, stress-ng, file sharing, virtiofs, bind mount, io
@z

@x
A build or test run that works on your source tree reads and writes across its
files at once. This check puts that load on a folder shared from your machine.
Two workers each write 2 GB at random locations and read it back at random
locations for 5 seconds, using `stress-ng`.
@y
A build or test run that works on your source tree reads and writes across its
files at once. This check puts that load on a folder shared from your machine.
Two workers each write 2 GB at random locations and read it back at random
locations for 5 seconds, using `stress-ng`.
@z

@x
The result is a rate, not a duration. `stress-ng` counts the operations it
completes in 5 seconds. Higher is better. Read the
`bogo-ops-per-second-real-time` value.
@y
The result is a rate, not a duration. `stress-ng` counts the operations it
completes in 5 seconds. Higher is better. Read the
`bogo-ops-per-second-real-time` value.
@z

@x
Use `stress-ng` 0.21.02, the version Alpine 3.24 installs. Other versions count
the same work differently, so their numbers aren't comparable. Installing the
tool inside the container doesn't affect the result, because `stress-ng`
measures only its own 5 seconds.
@y
Use `stress-ng` 0.21.02, the version Alpine 3.24 installs. Other versions count
the same work differently, so their numbers aren't comparable. Installing the
tool inside the container doesn't affect the result, because `stress-ng`
measures only its own 5 seconds.
@z

@x
For how to repeat a check, see [Performance checks](/manuals/desktop/features/vmm/performance-checks/_index.md).
@y
For how to repeat a check, see [Performance checks](/manuals/desktop/features/vmm/performance-checks/_index.md).
@z

@x
> [!NOTE]
> This check fails on Docker Desktop with gRPC-FUSE file sharing, because that
> implementation doesn't let a program look at a file it already deleted. Use
> VirtioFS.
@y
> [!NOTE]
> This check fails on Docker Desktop with gRPC-FUSE file sharing, because that
> implementation doesn't let a program look at a file it already deleted. Use
> VirtioFS.
@z

@x
## Run the check
@y
## Run the check
@z

@x
1. Start from an empty shared folder:
@y
1. Start from an empty shared folder:
@z

@x
   ```console
   $ mkdir -p ~/perfcheck/stress-shared && cd ~/perfcheck/stress-shared
   $ rm -rf shared && mkdir shared
   ```
@y
   ```console
   $ mkdir -p ~/perfcheck/stress-shared && cd ~/perfcheck/stress-shared
   $ rm -rf shared && mkdir shared
   ```
@z

@x
2. Run the measurement and print the rate:
@y
2. Run the measurement and print the rate:
@z

@x
   ```console
   $ docker run --rm -v "$PWD/shared:/bench" -w /bench alpine:3.24.1 sh -c '
     apk add -q --no-cache stress-ng && stress-ng --hdd 2 --hdd-bytes 2G --hdd-opts wr-rnd,rd-rnd --timeout 5s --metrics-brief --yaml /tmp/metrics.yaml &&
     grep -E "stressor:|bogo-ops-per-second-real-time:" /tmp/metrics.yaml
   '
   ```
@y
   ```console
   $ docker run --rm -v "$PWD/shared:/bench" -w /bench alpine:3.24.1 sh -c '
     apk add -q --no-cache stress-ng && stress-ng --hdd 2 --hdd-bytes 2G --hdd-opts wr-rnd,rd-rnd --timeout 5s --metrics-brief --yaml /tmp/metrics.yaml &&
     grep -E "stressor:|bogo-ops-per-second-real-time:" /tmp/metrics.yaml
   '
   ```
@z

@x
   The output has this shape, with your own number:
@y
   The output has this shape, with your own number:
@z

@x
   ```text
       - stressor: hdd
         bogo-ops-per-second-real-time: 64821.661549
   ```
@y
   ```text
       - stressor: hdd
         bogo-ops-per-second-real-time: 64821.661549
   ```
@z

@x
3. Check that the run is valid. The command must exit without an error and
   print exactly one `stressor: hdd` line.
@y
3. Check that the run is valid. The command must exit without an error and
   print exactly one `stressor: hdd` line.
@z

@x
4. Clean up:
@y
4. Clean up:
@z

@x
   ```console
   $ rm -rf shared
   ```
@y
   ```console
   $ rm -rf shared
   ```
@z

@x
## Results that aren't valid
@y
## Results that aren't valid
@z

@x
- Any `stress-ng` other than 0.21.02.
- Docker Desktop with gRPC-FUSE file sharing. This check fails there, because that file sharing does not let a program look at a file it has deleted. Use VirtioFS.
@y
- Any `stress-ng` other than 0.21.02.
- Docker Desktop with gRPC-FUSE file sharing. This check fails there, because that file sharing does not let a program look at a file it has deleted. Use VirtioFS.
@z
