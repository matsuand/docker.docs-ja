%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

% __SUBDIR__ 対応

@x
title: Docker Sandboxes SDK
linkTitle: SDK
description: Install the Go or TypeScript SDK and find examples for working with Docker Sandboxes.
keywords: Docker Sandboxes, Go SDK, TypeScript SDK, module, API reference
@y
title: Docker Sandboxes SDK
linkTitle: SDK
description: Install the Go or TypeScript SDK and find examples for working with Docker Sandboxes.
keywords: Docker Sandboxes, Go SDK, TypeScript SDK, module, API reference
@z

@x
Use the Go or TypeScript SDK to run commands and manage sandboxes locally
or in Docker Cloud. [Run your first command](get-started.md) to try it locally.
@y
Use the Go or TypeScript SDK to run commands and manage sandboxes locally
or in Docker Cloud. [Run your first command](get-started.md) to try it locally.
@z

@x
<span id="install-the-go-sdk"></span>
@y
<span id="install-the-go-sdk"></span>
@z

@x
## Install the SDK
@y
## Install the SDK
@z

@x
{{< tabs group="sandboxes-sdk" persist=true >}}
{{< tab name="Go" >}}
@y
{{< tabs group="sandboxes-sdk" persist=true >}}
{{< tab name="Go" >}}
@z

@x
The SDK requires Go 1.27.0 or later. Run this command from your module directory.
@y
The SDK requires Go 1.27.0 or later. Run this command from your module directory.
@z

@x
```console
$ go get github.com/docker/sandbox-sdk/go
```
@y
```console
$ go get github.com/docker/sandbox-sdk/go
```
@z

@x
See the [Go SDK README](https://github.com/docker/sandbox-sdk/tree/main/go#readme)
and [Go example programs](https://github.com/docker/sandbox-sdk-samples).
@y
See the [Go SDK README](https://github.com/docker/sandbox-sdk/tree/main/go#readme)
and [Go example programs](https://github.com/docker/sandbox-sdk-samples).
@z

@x
{{< /tab >}}
{{< tab name="TypeScript" >}}
@y
{{< /tab >}}
{{< tab name="TypeScript" >}}
@z

@x
The [TypeScript SDK](https://www.npmjs.com/package/@docker/sandbox-sdk)
requires Node.js 20 or later and uses ES modules. Run this command in your
project directory.
@y
The [TypeScript SDK](https://www.npmjs.com/package/@docker/sandbox-sdk)
requires Node.js 20 or later and uses ES modules. Run this command in your
project directory.
@z

@x
```console
$ npm install @docker/sandbox-sdk
```
@y
```console
$ npm install @docker/sandbox-sdk
```
@z

@x
{{< /tab >}}
{{< /tabs >}}
@y
{{< /tab >}}
{{< /tabs >}}
@z

@x
## Use the examples
@y
## Use the examples
@z

@x
The [quickstart](get-started.md) is a complete program. The other examples
assume you have a [local or Cloud client](../connect.md) named `client`.
If you have a sandbox ID, use the same client to get a handle to the sandbox.
@y
The [quickstart](get-started.md) is a complete program. The other examples
assume you have a [local or Cloud client](../connect.md) named `client`.
If you have a sandbox ID, use the same client to get a handle to the sandbox.
@z

@x
{{< tabs group="sandboxes-sdk" persist=true >}}
{{< tab name="Go" >}}
@y
{{< tabs group="sandboxes-sdk" persist=true >}}
{{< tab name="Go" >}}
@z

@x
Import `github.com/docker/sandbox-sdk/go` as `sandbox` and pass a context
such as `context.Background()` as `ctx`.
@y
Import `github.com/docker/sandbox-sdk/go` as `sandbox` and pass a context
such as `context.Background()` as `ctx`.
@z

@x
```go
box, err := client.Sandboxes.Get(ctx, id)
if err != nil {
    return err
}
```
@y
```go
box, err := client.Sandboxes.Get(ctx, id)
if err != nil {
    return err
}
```
@z

@x
{{< /tab >}}
{{< tab name="TypeScript" >}}
@y
{{< /tab >}}
{{< tab name="TypeScript" >}}
@z

@x
```typescript
const sandbox = await client.sandboxes.get(sandboxId);
```
@y
```typescript
const sandbox = await client.sandboxes.get(sandboxId);
```
@z

@x
{{< /tab >}}
{{< /tabs >}}
@y
{{< /tab >}}
{{< /tabs >}}
@z

@x
## SDK topics
@y
## SDK topics
@z

@x
- [Create, find, stop, and delete sandboxes](lifecycle.md)
- [Choose kits, run an agent, and set compute resources](environments.md)
- [Run commands and collect output](processes.md)
- [Mount volumes and local directories](volumes.md)
- [Publish a TCP port](connectivity.md)
- [Manage secrets](secrets.md)
- [Check deployment features and wait for operations](operations.md)
- [Troubleshoot SDK errors](../troubleshooting.md)
@y
- [Create, find, stop, and delete sandboxes](lifecycle.md)
- [Choose kits, run an agent, and set compute resources](environments.md)
- [Run commands and collect output](processes.md)
- [Mount volumes and local directories](volumes.md)
- [Publish a TCP port](connectivity.md)
- [Manage secrets](secrets.md)
- [Check deployment features and wait for operations](operations.md)
- [Troubleshoot SDK errors](../troubleshooting.md)
@z

@x
For file transfers, snapshots, and scheduling, see the
[HTTP API reference](/reference/api/sandboxes/latest/).
@y
For file transfers, snapshots, and scheduling, see the
[HTTP API reference](__SUBDIR__/reference/api/sandboxes/latest/).
@z
