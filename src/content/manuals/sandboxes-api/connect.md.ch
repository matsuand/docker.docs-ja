%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Set up the Sandboxes API and SDK
linkTitle: Setup
description: Set up the local daemon or sign in to use the Cloud API.
keywords: Docker Sandboxes, local daemon, Unix socket, Go SDK, TypeScript SDK, Cloud
@y
title: Set up the Sandboxes API and SDK
linkTitle: Setup
description: Set up the local daemon or sign in to use the Cloud API.
keywords: Docker Sandboxes, local daemon, Unix socket, Go SDK, TypeScript SDK, Cloud
@z

@x
## Local
@y
## Local
@z

@x
Install [`sbx` v0.56.0 or later](/manuals/sandboxes-cli/install.md) and sign in with
`sbx login`. The daemon uses this sign-in for local API requests.
@y
Install [`sbx` v0.56.0 or later](/manuals/sandboxes-cli/install.md) and sign in with
`sbx login`. The daemon uses this sign-in for local API requests.
@z

@x
To transfer files or tar archives through the local API, install the
[`sbx` nightly build](https://github.com/docker/sbx-releases#nightly-releases).
The local daemon in `sbx` v0.56.0 doesn't support these operations.
@y
To transfer files or tar archives through the local API, install the
[`sbx` nightly build](https://github.com/docker/sbx-releases#nightly-releases).
The local daemon in `sbx` v0.56.0 doesn't support these operations.
@z

@x
To use the local API, enable the experimental runtime for the daemon.
@y
To use the local API, enable the experimental runtime for the daemon.
@z

@x
> [!IMPORTANT]
>
> When you enable `feature.runtime-backend` and restart the daemon, every
> new local sandbox uses the experimental runtime, including sandboxes you start
> with the CLI. An `sbx` update can make those sandboxes stop working.
@y
> [!IMPORTANT]
>
> When you enable `feature.runtime-backend` and restart the daemon, every
> new local sandbox uses the experimental runtime, including sandboxes you start
> with the CLI. An `sbx` update can make those sandboxes stop working.
@z

@x
```bash
sbx settings set platform.allowExperimentalFeatures true
sbx settings set feature.runtime-backend true
```
@y
```bash
sbx settings set platform.allowExperimentalFeatures true
sbx settings set feature.runtime-backend true
```
@z

@x
If your build exposes a separate `feature.public-api` flag, also run
`sbx settings set feature.public-api true`.
@y
If your build exposes a separate `feature.public-api` flag, also run
`sbx settings set feature.public-api true`.
@z

@x
Restarting the daemon can interrupt running sandboxes. Save your work, then
restart the daemon and check its status.
@y
Restarting the daemon can interrupt running sandboxes. Save your work, then
restart the daemon and check its status.
@z

@x
```bash
sbx daemon restart
sbx daemon status
```
@y
```bash
sbx daemon restart
sbx daemon status
```
@z

@x
{{< tabs group="sandboxes-sdk" persist=true >}}
{{< tab name="Go" >}}
@y
{{< tabs group="sandboxes-sdk" persist=true >}}
{{< tab name="Go" >}}
@z

@x
`sandbox.CreateSandbox` connects to the local daemon by default. To list
sandboxes or manage other resources, create a local client.
@y
`sandbox.CreateSandbox` connects to the local daemon by default. To list
sandboxes or manage other resources, create a local client.
@z

@x
```go
client, err := sandbox.NewLocalClient()
```
@y
```go
client, err := sandbox.NewLocalClient()
```
@z

@x
To connect your Go client to a different daemon, pass that daemon's socket
path to `sandbox.WithLocalSocketPath`. Get the path from `sbx daemon status`.
@y
To connect your Go client to a different daemon, pass that daemon's socket
path to `sandbox.WithLocalSocketPath`. Get the path from `sbx daemon status`.
@z

@x
{{< /tab >}}
{{< tab name="TypeScript" >}}
@y
{{< /tab >}}
{{< tab name="TypeScript" >}}
@z

@x
Create a client that connects to the local daemon.
@y
Create a client that connects to the local daemon.
@z

@x
```typescript
import { Client } from "@docker/sandbox-sdk";
@y
```typescript
import { Client } from "@docker/sandbox-sdk";
@z

@x
const client = Client.local();
```
@y
const client = Client.local();
```
@z

@x
To use a different daemon, pass `Client.local({ socketPath })` the socket
path from `sbx daemon status`.
@y
To use a different daemon, pass `Client.local({ socketPath })` the socket
path from `sbx daemon status`.
@z

@x
{{< /tab >}}
{{< /tabs >}}
@y
{{< /tab >}}
{{< /tabs >}}
@z

@x
The [REST API quickstart](http-api/get-started.md#run-a-command-locally) shows
how to send requests to the local daemon on macOS, Linux, and Windows.
@y
The [REST API quickstart](http-api/get-started.md#run-a-command-locally) shows
how to send requests to the local daemon on macOS, Linux, and Windows.
@z

@x
### Return to regular CLI use
@y
### Return to regular CLI use
@z

@x
When you finish using the local API or SDK, Docker recommends turning off
the flag for everyday CLI use. Save your work before restarting the daemon.
@y
When you finish using the local API or SDK, Docker recommends turning off
the flag for everyday CLI use. Save your work before restarting the daemon.
@z

@x
```bash
sbx settings set feature.runtime-backend false
sbx daemon restart
```
@y
```bash
sbx settings set feature.runtime-backend false
sbx daemon restart
```
@z

@x
## Cloud
@y
## Cloud
@z

@x
Follow [Cloud authentication](authentication.md) to set up a Cloud
client in Go or TypeScript. The same guide covers bearer tokens for HTTP requests.
See [Connect to Cloud](sdk/get-started.md#connect-to-cloud) to use the client
in the quickstart.
@y
Follow [Cloud authentication](authentication.md) to set up a Cloud
client in Go or TypeScript. The same guide covers bearer tokens for HTTP requests.
See [Connect to Cloud](sdk/get-started.md#connect-to-cloud) to use the client
in the quickstart.
@z

@x
## Check support
@y
## Check support
@z

@x
See [Feature availability](cloud-vs-local.md) to compare local and Cloud support.
Check [deployment features](sdk/operations.md#check-what-your-deployment-serves)
for the actions your target and daemon version support.
@y
See [Feature availability](cloud-vs-local.md) to compare local and Cloud support.
Check [deployment features](sdk/operations.md#check-what-your-deployment-serves)
for the actions your target and daemon version support.
@z
