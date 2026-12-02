%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Time the first text search in a shared repository
linkTitle: First text search
description: Measure how long a ripgrep search takes in a container on a large repository shared from your machine.
keywords: docker desktop, performance, benchmark, ripgrep, file sharing, virtiofs, bind mount
@y
title: Time the first text search in a shared repository
linkTitle: First text search
description: Measure how long a ripgrep search takes in a container on a large repository shared from your machine.
keywords: docker desktop, performance, benchmark, ripgrep, file sharing, virtiofs, bind mount
@z

@x
This check measures one `ripgrep` search for a fixed string across a freshly
created checkout of PostHog shared in from your machine. The checkout has about
47 000 files and is 589 MB. Nothing reads the files through the container
before the search.
@y
This check measures one `ripgrep` search for a fixed string across a freshly
created checkout of PostHog shared in from your machine. The checkout has about
47 000 files and is 589 MB. Nothing reads the files through the container
before the search.
@z

@x
The result is the duration of the single search command in milliseconds,
measured inside the container. `ripgrep` chooses its own thread count. The
parallelism your engine gives a container is part of what you measure.
@y
The result is the duration of the single search command in milliseconds,
measured inside the container. `ripgrep` chooses its own thread count. The
parallelism your engine gives a container is part of what you measure.
@z

@x
For how durations are taken and how to repeat a check, see
[Performance checks](/manuals/desktop/features/vmm/performance-checks/_index.md).
@y
For how durations are taken and how to repeat a check, see
[Performance checks](/manuals/desktop/features/vmm/performance-checks/_index.md).
@z

@x
## Get the source
@y
## Get the source
@z

@x
```console
$ mkdir -p ~/perfcheck/code-search && cd ~/perfcheck/code-search
@y
```console
$ mkdir -p ~/perfcheck/code-search && cd ~/perfcheck/code-search
@z

@x
$ git init --bare -q posthog-mirror.git
$ git -C posthog-mirror.git remote add origin https://github.com/PostHog/posthog.git
$ git -C posthog-mirror.git fetch -q --depth=1 origin 4fa8e10ae2e988fd64ce93c8408856100af16c4f
$ git -C posthog-mirror.git update-ref refs/heads/pinned FETCH_HEAD
@y
$ git init --bare -q posthog-mirror.git
$ git -C posthog-mirror.git remote add origin https://github.com/PostHog/posthog.git
$ git -C posthog-mirror.git fetch -q --depth=1 origin 4fa8e10ae2e988fd64ce93c8408856100af16c4f
$ git -C posthog-mirror.git update-ref refs/heads/pinned FETCH_HEAD
@z

@x
$ git -C posthog-mirror.git rev-parse refs/heads/pinned
4fa8e10ae2e988fd64ce93c8408856100af16c4f
```
@y
$ git -C posthog-mirror.git rev-parse refs/heads/pinned
4fa8e10ae2e988fd64ce93c8408856100af16c4f
```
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
   $ git clone -q --no-local --no-checkout posthog-mirror.git fixture/repo
   $ git -C fixture/repo checkout -q --detach 4fa8e10ae2e988fd64ce93c8408856100af16c4f
   ```
@y
   ```console
   $ rm -rf fixture && mkdir fixture
   $ git clone -q --no-local --no-checkout posthog-mirror.git fixture/repo
   $ git -C fixture/repo checkout -q --detach 4fa8e10ae2e988fd64ce93c8408856100af16c4f
   ```
@z

@x
2. Start a container with the checkout shared in, and install `ripgrep`.
   Neither command reads the checkout.
@y
2. Start a container with the checkout shared in, and install `ripgrep`.
   Neither command reads the checkout.
@z

@x
   ```console
   $ docker run -d --rm --name perfcheck-code-search \
     -v "$PWD/fixture/repo:/work" -w /work \
     alpine:3.24.1 sleep infinity
@y
   ```console
   $ docker run -d --rm --name perfcheck-code-search \
     -v "$PWD/fixture/repo:/work" -w /work \
     alpine:3.24.1 sleep infinity
@z

@x
   $ docker exec perfcheck-code-search apk add --no-cache ripgrep=~15.1.0 coreutils
   ```
@y
   $ docker exec perfcheck-code-search apk add --no-cache ripgrep=~15.1.0 coreutils
   ```
@z

@x
3. Confirm the version. Different `ripgrep` releases search at different
   speeds.
@y
3. Confirm the version. Different `ripgrep` releases search at different
   speeds.
@z

@x
   ```console
   $ docker exec perfcheck-code-search sh -c 'rg --version | head -1'
   ripgrep 15.1.0
   ```
@y
   ```console
   $ docker exec perfcheck-code-search sh -c 'rg --version | head -1'
   ripgrep 15.1.0
   ```
@z

@x
4. Run the timed command:
@y
4. Run the timed command:
@z

@x
   ```console
   $ docker exec perfcheck-code-search sh -c '
     set -e
     start=$(date +%s%3N)
     rg --no-config --hidden --glob "!.git/**" --fixed-strings posthog . >/dev/null
     end=$(date +%s%3N)
     printf "search_ms=%s\n" "$((end - start))"
   '
   ```
@y
   ```console
   $ docker exec perfcheck-code-search sh -c '
     set -e
     start=$(date +%s%3N)
     rg --no-config --hidden --glob "!.git/**" --fixed-strings posthog . >/dev/null
     end=$(date +%s%3N)
     printf "search_ms=%s\n" "$((end - start))"
   '
   ```
@z

@x
   The value of `search_ms` is the result.
@y
   The value of `search_ms` is the result.
@z

@x
5. Check that the run is valid. Run the same search again, without timing it,
   and compare the output with the expected values:
@y
5. Check that the run is valid. Run the same search again, without timing it,
   and compare the output with the expected values:
@z

@x
   ```console
   $ docker exec perfcheck-code-search sh -c '
     rg --no-config --hidden --glob "!.git/**" --fixed-strings posthog . > /tmp/search.out
     printf "lines=%s\n"  "$(wc -l < /tmp/search.out | tr -d " ")"
     printf "digest=%s\n" "$(sed "s/\r$//" /tmp/search.out | LC_ALL=C sort | sha256sum | cut -d " " -f 1)"
   '
   ```
@y
   ```console
   $ docker exec perfcheck-code-search sh -c '
     rg --no-config --hidden --glob "!.git/**" --fixed-strings posthog . > /tmp/search.out
     printf "lines=%s\n"  "$(wc -l < /tmp/search.out | tr -d " ")"
     printf "digest=%s\n" "$(sed "s/\r$//" /tmp/search.out | LC_ALL=C sort | sha256sum | cut -d " " -f 1)"
   '
   ```
@z

@x
   Expected output:
@y
   Expected output:
@z

@x
   ```text
   lines=177556
   digest=7b8e6be6abc6421718afda2e33a16b59b137f300895b75a2cea42ce98a9de996
   ```
@y
   ```text
   lines=177556
   digest=7b8e6be6abc6421718afda2e33a16b59b137f300895b75a2cea42ce98a9de996
   ```
@z

@x
   Any other output means you searched a different set of files or used a
   different `ripgrep` version. The duration isn't comparable.
@y
   Any other output means you searched a different set of files or used a
   different `ripgrep` version. The duration isn't comparable.
@z

@x
6. Clean up:
@y
6. Clean up:
@z

@x
   ```console
   $ docker rm -f perfcheck-code-search
   $ rm -rf fixture
   ```
@y
   ```console
   $ docker rm -f perfcheck-code-search
   $ rm -rf fixture
   ```
@z
