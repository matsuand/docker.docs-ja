%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Performance checks
linkTitle: Performance checks
description: Run the commands behind Docker's published performance numbers on your own machine and compare engines or settings.
keywords: docker desktop, performance, benchmark, vmm, docker vmm, file sharing, virtiofs, build, io
@y
title: Performance checks
linkTitle: Performance checks
description: Run the commands behind Docker's published performance numbers on your own machine and compare engines or settings.
keywords: docker desktop, performance, benchmark, vmm, docker vmm, file sharing, virtiofs, build, io
@z

@x
Every number in Docker's published performance results comes from a command you
can run yourself. Most numbers are the duration of a command. Two are a rate
reported by a test tool. These pages show you how to run each command and read
the same figure from your terminal.
@y
Every number in Docker's published performance results comes from a command you
can run yourself. Most numbers are the duration of a command. Two are a rate
reported by a test tool. These pages show you how to run each command and read
the same figure from your terminal.
@z

@x
Each check uses public repositories or public images pinned to an exact version,
so you time the same work as the published number. Each page is self-contained.
Pick the number you want to verify and follow that page.
@y
Each check uses public repositories or public images pinned to an exact version,
so you time the same work as the published number. Each page is self-contained.
Pick the number you want to verify and follow that page.
@z

@x
## Checks
@y
## Checks
@z

@x
| Check | Result |
| ----- | ------ |
| [First `git status` in a shared repository](git-status.md) | Milliseconds, measured in the container |
| [First text search in a shared repository](code-search.md) | Milliseconds, measured in the container |
| [`git worktree add` in a shared folder](git-worktree.md) | Milliseconds, measured in the container |
| [Image build with a large `COPY`](build-copy-source.md) | Build time |
| [Image build with 20 steps](build-steps.md) | Milliseconds per step |
| [Rust compilation in an image build](build-rust.md) | Build time |
| [Multi-service Compose startup](compose-startup.md) | Time until a request succeeds |
| [Kubernetes install](kubernetes-startup.md) | Time until a checkout succeeds |
| [Small files in a shared folder](small-files.md) | Time for four containers |
| [Random reads and writes in a shared folder](random-io-shared.md) | Operations per second |
| [Random reads from a large file in a shared folder](random-read-shared.md) | Time for 25 000 reads |
| [Random reads from a large file in a container](random-read-container.md) | Time for 25 000 reads |
| [Random writes to a large file in a container](random-write-container.md) | Time for 25 000 writes |
| [Random reads and writes on container storage](random-io-container.md) | Operations per second |
@y
| Check | Result |
| ----- | ------ |
| [First `git status` in a shared repository](git-status.md) | Milliseconds, measured in the container |
| [First text search in a shared repository](code-search.md) | Milliseconds, measured in the container |
| [`git worktree add` in a shared folder](git-worktree.md) | Milliseconds, measured in the container |
| [Image build with a large `COPY`](build-copy-source.md) | Build time |
| [Image build with 20 steps](build-steps.md) | Milliseconds per step |
| [Rust compilation in an image build](build-rust.md) | Build time |
| [Multi-service Compose startup](compose-startup.md) | Time until a request succeeds |
| [Kubernetes install](kubernetes-startup.md) | Time until a checkout succeeds |
| [Small files in a shared folder](small-files.md) | Time for four containers |
| [Random reads and writes in a shared folder](random-io-shared.md) | Operations per second |
| [Random reads from a large file in a shared folder](random-read-shared.md) | Time for 25 000 reads |
| [Random reads from a large file in a container](random-read-container.md) | Time for 25 000 reads |
| [Random writes to a large file in a container](random-write-container.md) | Time for 25 000 writes |
| [Random reads and writes on container storage](random-io-container.md) | Operations per second |
@z

@x
## Prerequisites
@y
## Prerequisites
@z

@x
All checks need:
@y
All checks need:
@z

@x
- The engine you want to measure with the `docker` command working.
- `bash` or `zsh`. The timing relies on the shell's `time` keyword. On Windows,
  use Git Bash or run everything in WSL. Don't mix the two environments in one
  set of runs.
- Git v2.20 or later.
- 2-15 GB of free disk space, depending on the check.
- 10-60 minutes per check, mostly for the first download of images and source code.
@y
- The engine you want to measure with the `docker` command working.
- `bash` or `zsh`. The timing relies on the shell's `time` keyword. On Windows,
  use Git Bash or run everything in WSL. Don't mix the two environments in one
  set of runs.
- Git v2.20 or later.
- 2-15 GB of free disk space, depending on the check.
- 10-60 minutes per check, mostly for the first download of images and source code.
@z

@x
Two checks need more:
@y
Two checks need more:
@z

@x
- [Compose startup](compose-startup.md) needs Docker Compose 2.24.4 or later
  and `curl`. It also needs about 12 GB for images.
- [Kubernetes install](kubernetes-startup.md) needs a single-node local cluster
  from the engine you're measuring, such as Docker Desktop's Kubernetes, with
  `kubectl` pointing at it. It also needs `helm`, `curl`, and `jq`.
@y
- [Compose startup](compose-startup.md) needs Docker Compose 2.24.4 or later
  and `curl`. It also needs about 12 GB for images.
- [Kubernetes install](kubernetes-startup.md) needs a single-node local cluster
  from the engine you're measuring, such as Docker Desktop's Kubernetes, with
  `kubectl` pointing at it. It also needs `helm`, `curl`, and `jq`.
@z

@x
Work in a folder your engine can share. On Docker Desktop, that's a path inside
your home directory that's listed in **Settings** > **Resources** > **File
sharing**. On Mac, `/tmp` usually isn't shared. The instructions use
`~/perfcheck`, with one subfolder for each check.
@y
Work in a folder your engine can share. On Docker Desktop, that's a path inside
your home directory that's listed in **Settings** > **Resources** > **File
sharing**. On Mac, `/tmp` usually isn't shared. The instructions use
`~/perfcheck`, with one subfolder for each check.
@z

@x
For reliable results:
@y
For reliable results:
@z

@x
- Close builds, IDE indexing, backups, and antivirus scans.
- Connect laptops to power.
- Run one check at a time.
@y
- Close builds, IDE indexing, backups, and antivirus scans.
- Connect laptops to power.
- Run one check at a time.
@z

@x
### Record your environment
@y
### Record your environment
@z

@x
A duration is only meaningful with the machine and settings it came from. Save
the output of these commands before you start:
@y
A duration is only meaningful with the machine and settings it came from. Save
the output of these commands before you start:
@z

@x
```console
$ docker version
$ docker info
$ uname -a
```
@y
```console
$ docker version
$ docker info
$ uname -a
```
@z

@x
On Docker Desktop, also record these settings:
@y
On Docker Desktop, also record these settings:
@z

@x
- CPU and memory limits for the virtual machine
- Virtualization backend, such as Apple Virtualization, Docker VMM, WSL 2, or
  Hyper-V
- File sharing implementation, such as VirtioFS, gRPC-FUSE, or osxfs
- Whether the containerd image store is turned on
- Whether Rosetta or other emulation is turned on
@y
- CPU and memory limits for the virtual machine
- Virtualization backend, such as Apple Virtualization, Docker VMM, WSL 2, or
  Hyper-V
- File sharing implementation, such as VirtioFS, gRPC-FUSE, or osxfs
- Whether the containerd image store is turned on
- Whether Rosetta or other emulation is turned on
@z

@x
Any one of these can change a result by more than a factor of two.
@y
Any one of these can change a result by more than a factor of two.
@z

@x
## How durations are taken
@y
## How durations are taken
@z

@x
Checks use one of two methods, and each page says which.
@y
Checks use one of two methods, and each page says which.
@z

@x
### On your machine
@y
### On your machine
@z

@x
The shell's `time` keyword measures the command:
@y
The shell's `time` keyword measures the command:
@z

@x
```console
$ time docker build ...
real    0m22.964s
user    0m1.760s
sys     0m0.929s
```
@y
```console
$ time docker build ...
real    0m22.964s
user    0m1.760s
sys     0m0.929s
```
@z

@x
The value to record is the elapsed time. In bash, that's `real`. In zsh, the same
command prints one line ending in `22.964 total`, and the elapsed time is the
number before `total`.
@y
The value to record is the elapsed time. In bash, that's `real`. In zsh, the same
command prints one line ending in `22.964 total`, and the elapsed time is the
number before `total`.
@z

@x
### Inside a container
@y
### Inside a container
@z

@x
Checks that time a command in a running container read the clock before and
after the command, inside the same container:
@y
Checks that time a command in a running container read the clock before and
after the command, inside the same container:
@z

@x
```console
$ docker exec some-container sh -c '
  start=$(date +%s%3N)
  ...the command...
  end=$(date +%s%3N)
  printf "ms=%s\n" "$((end - start))"
'
```
@y
```console
$ docker exec some-container sh -c '
  start=$(date +%s%3N)
  ...the command...
  end=$(date +%s%3N)
  printf "ms=%s\n" "$((end - start))"
'
```
@z

@x
This keeps container startup and `docker exec` overhead out of the duration.
Alpine's built-in `date` can't print fractions of a second, so these checks
install GNU coreutils before timing starts.
@y
This keeps container startup and `docker exec` overhead out of the duration.
Alpine's built-in `date` can't print fractions of a second, so these checks
install GNU coreutils before timing starts.
@z

@x
### Rates
@y
### Rates
@z

@x
Two checks report a rate instead of a duration. `stress-ng` runs for 5 seconds
and reports operations per second. Higher is better.
@y
Two checks report a rate instead of a duration. `stress-ng` runs for 5 seconds
and reports operations per second. Higher is better.
@z

@x
## Repeat a check
@y
## Repeat a check
@z

@x
If a result surprises you, run the check two or three times and compare the middle result. 
The first run of a session is often the slowest.
@y
If a result surprises you, run the check two or three times and compare the middle result. 
The first run of a session is often the slowest.
@z

@x
To repeat a check:
@y
To repeat a check:
@z

@x
- Start from a fresh copy of the source or folder. These checks measure doing
  something for the first time. Re-running on the same files measures warm
  caches. Each page lists what to delete.
- Empty the engine's file cache between runs:
@y
- Start from a fresh copy of the source or folder. These checks measure doing
  something for the first time. Re-running on the same files measures warm
  caches. Each page lists what to delete.
- Empty the engine's file cache between runs:
@z

@x
  ```console
  $ docker run --rm --privileged alpine:3.24 sh -c 'sync && echo 3 > /proc/sys/vm/drop_caches'
  ```
@y
  ```console
  $ docker run --rm --privileged alpine:3.24 sh -c 'sync && echo 3 > /proc/sys/vm/drop_caches'
  ```
@z

@x
  This empties the cache in the engine's virtual machine, where the work
  happens, not on your computer. If your engine refuses `--privileged`, skip
  this step.
@y
  This empties the cache in the engine's virtual machine, where the work
  happens, not on your computer. If your engine refuses `--privileged`, skip
  this step.
@z

@x
## Interpret results
@y
## Interpret results
@z

@x
Your durations differ from the published ones because they depend on your
hardware, engine, and settings. Measure two engines or two settings on one machine, and the difference should match the published difference.
@y
Your durations differ from the published ones because they depend on your
hardware, engine, and settings. Measure two engines or two settings on one machine, and the difference should match the published difference.
@z

@x
- Treat differences under about 20% as noise. Internal testing showed one check drift from 235 ms to 180 ms over 20 minutes as the daemon and file cache settled.
- If the standard deviation of your durations is more than about 15% of their
  mean, something on the machine is interfering. Discard the runs.
@y
- Treat differences under about 20% as noise. Internal testing showed one check drift from 235 ms to 180 ms over 20 minutes as the daemon and file cache settled.
- If the standard deviation of your durations is more than about 15% of their
  mean, something on the machine is interfering. Discard the runs.
@z
