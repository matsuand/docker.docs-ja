%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

% __SUBDIR__ 対応

@x
title: Reach a service inside a sandbox
linkTitle: Connectivity
description: Publish a TCP port to reach a service inside a sandbox.
keywords: Docker Sandboxes, published ports, endpoint, SSH, Go SDK, TypeScript SDK
@y
title: Reach a service inside a sandbox
linkTitle: Connectivity
description: Publish a TCP port to reach a service inside a sandbox.
keywords: Docker Sandboxes, published ports, endpoint, SSH, Go SDK, TypeScript SDK
@z

@x
Publish a port when you need to reach a service running inside a sandbox.
A published port can make the service reachable outside the sandbox, so
configure access controls on the service. For an interactive command, you
can [attach to a terminal](processes.md#attach-to-a-terminal) instead.
@y
Publish a port when you need to reach a service running inside a sandbox.
A published port can make the service reachable outside the sandbox, so
configure access controls on the service. For an interactive command, you
can [attach to a terminal](processes.md#attach-to-a-terminal) instead.
@z

@x
## Publish a TCP port
@y
## Publish a TCP port
@z

@x
Start your service and have it listen on the sandbox's network interface.
With a [local or Cloud client](../connect.md), publish the port and read
the URL or bindings returned by the SDK.
@y
Start your service and have it listen on the sandbox's network interface.
With a [local or Cloud client](../connect.md), publish the port and read
the URL or bindings returned by the SDK.
@z

@x
{{< tabs group="sandboxes-sdk" persist=true >}}
{{< tab name="Go" >}}
@y
{{< tabs group="sandboxes-sdk" persist=true >}}
{{< tab name="Go" >}}
@z

@x
```go
port, err := box.CreatePort(ctx, 8080)
if err != nil {
    return err
}
defer box.DeletePort(ctx, 8080)
@y
```go
port, err := box.CreatePort(ctx, 8080)
if err != nil {
    return err
}
defer box.DeletePort(ctx, 8080)
@z

@x
fmt.Println(port.URL, port.Bindings)
```
@y
fmt.Println(port.URL, port.Bindings)
```
@z

@x
Connect to the service before the function returns. The deferred
`DeletePort` call unpublishes the port when the function exits. To look up
a published port by number, call `box.Port(ctx, 8080)`. To list all published
ports, iterate over `box.Ports(ctx, sandbox.ListPortsOptions{})`.
@y
Connect to the service before the function returns. The deferred
`DeletePort` call unpublishes the port when the function exits. To look up
a published port by number, call `box.Port(ctx, 8080)`. To list all published
ports, iterate over `box.Ports(ctx, sandbox.ListPortsOptions{})`.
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
const port = await sandbox.createPort(8080);
@y
```typescript
const port = await sandbox.createPort(8080);
@z

@x
try {
  console.log(port.url, port.bindings);
  // Connect to the service here.
} finally {
  await port.delete();
}
```
@y
try {
  console.log(port.url, port.bindings);
  // Connect to the service here.
} finally {
  await port.delete();
}
```
@z

@x
`port.delete()` unpublishes the port and leaves the service running.
Use `await sandbox.port(8080)` to look up a published port or iterate over
`sandbox.ports()` to list all published ports.
@y
`port.delete()` unpublishes the port and leaves the service running.
Use `await sandbox.port(8080)` to look up a published port or iterate over
`sandbox.ports()` to list all published ports.
@z

@x
{{< /tab >}}
{{< /tabs >}}
@y
{{< /tab >}}
{{< /tabs >}}
@z

@x
The HTTP reference covers
[endpoint tokens](/reference/api/sandboxes/latest/operations/createEndpointToken/)
and [SSH certificates](/reference/api/sandboxes/latest/operations/createSshCertificate/).
@y
The HTTP reference covers
[endpoint tokens](__SUBDIR__/reference/api/sandboxes/latest/operations/createEndpointToken/)
and [SSH certificates](__SUBDIR__/reference/api/sandboxes/latest/operations/createSshCertificate/).
@z
