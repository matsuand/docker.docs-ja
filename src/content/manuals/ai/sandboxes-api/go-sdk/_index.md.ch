%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

% __SUBDIR__ 対応

@x
title: Docker Sandboxes Go SDK
linkTitle: Go SDK
description: Install the Go SDK and find examples for working with Docker Sandboxes.
keywords: Docker Sandboxes, Go SDK, module, API reference
@y
title: Docker Sandboxes Go SDK
linkTitle: Go SDK
description: Install the Go SDK and find examples for working with Docker Sandboxes.
keywords: Docker Sandboxes, Go SDK, module, API reference
@z

@x
The Go SDK gives your application a way to run commands and manage sandboxes
on your machine or in Cloud. [Run your first command](get-started.md) to try it
locally, then use the guides below to adapt the example to your application.
@y
The Go SDK gives your application a way to run commands and manage sandboxes
on your machine or in Cloud. [Run your first command](get-started.md) to try it
locally, then use the guides below to adapt the example to your application.
@z

@x
## Install the Go SDK
@y
## Install the Go SDK
@z

@x
The SDK requires Go 1.27.0 or later. Run this command from your module directory.
@y
The SDK requires Go 1.27.0 or later. Run this command from your module directory.
@z

@x
```bash
go get github.com/docker/sandbox-sdk/go
```
@y
```bash
go get github.com/docker/sandbox-sdk/go
```
@z

@x
See the [SDK README](https://github.com/docker/sandbox-sdk/tree/main/go#readme)
for a quick introduction. The [example programs](https://github.com/docker/sandbox-sdk-samples)
show how to run commands and attach a terminal.
@y
See the [SDK README](https://github.com/docker/sandbox-sdk/tree/main/go#readme)
for a quick introduction. The [example programs](https://github.com/docker/sandbox-sdk-samples)
show how to run commands and attach a terminal.
@z

@x
## Use the examples
@y
## Use the examples
@z

@x
Import the Go SDK as `sandbox` and pass a context such as
`context.Background()` as `ctx`. The [quickstart](get-started.md) uses
`sandbox.CreateSandbox`, which connects to the local daemon by default.
@y
Import the Go SDK as `sandbox` and pass a context such as
`context.Background()` as `ctx`. The [quickstart](get-started.md) uses
`sandbox.CreateSandbox`, which connects to the local daemon by default.
@z

@x
For examples that use `client`, create a [local or Cloud client](../connect.md).
Use the same client to create a sandbox and work with its resources. If you
already have a sandbox ID, get the `box` handle with
`client.Sandboxes.Get(ctx, id)`.
@y
For examples that use `client`, create a [local or Cloud client](../connect.md).
Use the same client to create a sandbox and work with its resources. If you
already have a sandbox ID, get the `box` handle with
`client.Sandboxes.Get(ctx, id)`.
@z

@x
## SDK topics
@y
## SDK topics
@z

@x
| SDK surface | Guide |
| --- | --- |
| `Client.Sandboxes`, `Sandbox`, `SandboxSpec` | [Lifecycle](lifecycle.md) and [environments](environments.md) |
| `Client.Kits`, `KitCommands` | [Kits and environments](environments.md) and [running an agent](environments.md#run-an-agent) |
| `Cmd`, `Process`, `Attachment`, `Console` | [Processes and output](processes.md) |
| `Client.Volumes`, `Volume`, `StorageMount` | [Volumes and host directories](volumes.md) |
| `Sandbox.CreatePort`, `Port` | [Connectivity](connectivity.md) |
| `Client.Secrets`, `Secret` | [Secrets](secrets.md) |
| `Client.Features`, `Operation[T]` | [Deployment features and asynchronous operations](operations.md) |
| `Error`, `OperationError`, `ExitError` | [Troubleshooting](../troubleshooting.md) |
@y
| SDK surface | Guide |
| --- | --- |
| `Client.Sandboxes`, `Sandbox`, `SandboxSpec` | [Lifecycle](lifecycle.md) and [environments](environments.md) |
| `Client.Kits`, `KitCommands` | [Kits and environments](environments.md) and [running an agent](environments.md#run-an-agent) |
| `Cmd`, `Process`, `Attachment`, `Console` | [Processes and output](processes.md) |
| `Client.Volumes`, `Volume`, `StorageMount` | [Volumes and host directories](volumes.md) |
| `Sandbox.CreatePort`, `Port` | [Connectivity](connectivity.md) |
| `Client.Secrets`, `Secret` | [Secrets](secrets.md) |
| `Client.Features`, `Operation[T]` | [Deployment features and asynchronous operations](operations.md) |
| `Error`, `OperationError`, `ExitError` | [Troubleshooting](../troubleshooting.md) |
@z

@x
For operations without a typed Go method, such as transferring files, taking
snapshots, or scheduling work, see the [HTTP API reference](/reference/api/sandboxes/latest/).
@y
For operations without a typed Go method, such as transferring files, taking
snapshots, or scheduling work, see the [HTTP API reference](__SUBDIR__/reference/api/sandboxes/latest/).
@z
