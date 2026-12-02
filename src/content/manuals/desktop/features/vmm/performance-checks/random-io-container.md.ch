%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Measure random reads and writes on container storage
linkTitle: Random I/O, container
description: Measure random read and write throughput on a container's own storage with stress-ng.
keywords: docker desktop, performance, benchmark, stress-ng, container storage, io
@y
title: Measure random reads and writes on container storage
linkTitle: Random I/O, container
description: Measure random read and write throughput on a container's own storage with stress-ng.
keywords: docker desktop, performance, benchmark, stress-ng, container storage, io
@z

@x
This check puts the same load as [random reads and writes in a shared
folder](random-io-shared.md) on the container's own storage. Two workers each
write 2 GB at random locations and read it back at random locations for
5 seconds. It represents an application in a container that writes logs,
temporary files, and data while also reading them.
@y
This check puts the same load as [random reads and writes in a shared
folder](random-io-shared.md) on the container's own storage. Two workers each
write 2 GB at random locations and read it back at random locations for
5 seconds. It represents an application in a container that writes logs,
temporary files, and data while also reading them.
@z

@x
The result is a rate reported by `stress-ng`. Higher is better. Read the
`bogo-ops-per-second-real-time` value.
@y
The result is a rate reported by `stress-ng`. Higher is better. Read the
`bogo-ops-per-second-real-time` value.
@z

@x
Use `stress-ng` 0.21.02, the version Alpine 3.24 installs. Other versions count
the same work differently, so their numbers aren't comparable.
@y
Use `stress-ng` 0.21.02, the version Alpine 3.24 installs. Other versions count
the same work differently, so their numbers aren't comparable.
@z

@x
For how to repeat a check, see [Performance checks](/manuals/desktop/features/vmm/performance-checks/_index.md).
@y
For how to repeat a check, see [Performance checks](/manuals/desktop/features/vmm/performance-checks/_index.md).
@z

@x
## Run the check
@y
## Run the check
@z

@x
1. Run the measurement and print the rate:
@y
1. Run the measurement and print the rate:
@z

@x
   ```console
   $ docker run --rm -w /bench alpine:3.24.1 sh -c '
     apk add -q --no-cache stress-ng && stress-ng --hdd 2 --hdd-bytes 2G --hdd-opts wr-rnd,rd-rnd --timeout 5s --metrics-brief --yaml /tmp/metrics.yaml &&
     grep -E "stressor:|bogo-ops-per-second-real-time:" /tmp/metrics.yaml
   '
   ```
@y
   ```console
   $ docker run --rm -w /bench alpine:3.24.1 sh -c '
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
2. Check that the run is valid. The command must exit without an error and
   print exactly one `stressor: hdd` line. There's nothing to clean up.
@y
2. Check that the run is valid. The command must exit without an error and
   print exactly one `stressor: hdd` line. There's nothing to clean up.
@z
