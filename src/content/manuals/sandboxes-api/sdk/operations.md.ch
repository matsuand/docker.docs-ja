%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Deployment features and asynchronous operations
linkTitle: Features and operations
description: Discover what a deployment supports and track operations to their final state.
keywords: Docker Sandboxes, features, asynchronous operations, polling
@y
title: Deployment features and asynchronous operations
linkTitle: Features and operations
description: Discover what a deployment supports and track operations to their final state.
keywords: Docker Sandboxes, features, asynchronous operations, polling
@z

@x
Check which actions your daemon or Cloud deployment supports and track
long-running changes such as sandbox creation.
@y
Check which actions your daemon or Cloud deployment supports and track
long-running changes such as sandbox creation.
@z

@x
## Check what your deployment serves
@y
## Check what your deployment serves
@z

@x
Fetch the feature document with your [local or Cloud client](../connect.md).
An action with `served: true` is available. The document also lists supported
inputs and limits. Here, the action is reading a background process's output.
@y
Fetch the feature document with your [local or Cloud client](../connect.md).
An action with `served: true` is available. The document also lists supported
inputs and limits. Here, the action is reading a background process's output.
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
features, err := client.Features.Get(ctx)
if err != nil {
    return err
}
fmt.Println(features.Actions["process.get_output"].Served)
```
@y
```go
features, err := client.Features.Get(ctx)
if err != nil {
    return err
}
fmt.Println(features.Actions["process.get_output"].Served)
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
const features = await client.features.get();
@y
```typescript
const features = await client.features.get();
@z

@x
if (!features.actions["process.get_output"]?.served) {
  throw new Error("This deployment doesn't support reading process output");
}
```
@y
if (!features.actions["process.get_output"]?.served) {
  throw new Error("This deployment doesn't support reading process output");
}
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
The SDK checks advertised support for actions that require it. Your account
permissions still apply when you make the request.
@y
The SDK checks advertised support for actions that require it. Your account
permissions still apply when you make the request.
@z

@x
## Wait for a mutation
@y
## Wait for a mutation
@z

@x
A sandbox ID identifies the sandbox. An operation ID identifies a particular
change, such as creating that sandbox. The SDK's blocking lifecycle methods
poll for you. If you need the sandbox ID while creation is still in progress,
start the operation and wait for it separately.
@y
A sandbox ID identifies the sandbox. An operation ID identifies a particular
change, such as creating that sandbox. The SDK's blocking lifecycle methods
poll for you. If you need the sandbox ID while creation is still in progress,
start the operation and wait for it separately.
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
op, err := client.Sandboxes.BeginCreate(ctx)
if err != nil {
    return err
}
fmt.Println(op.ResourceID())
@y
```go
op, err := client.Sandboxes.BeginCreate(ctx)
if err != nil {
    return err
}
fmt.Println(op.ResourceID())
@z

@x
box, err := op.Wait(ctx)
if err != nil {
    return err
}
fmt.Println(box.Status())
```
@y
box, err := op.Wait(ctx)
if err != nil {
    return err
}
fmt.Println(box.Status())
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
const operation = await client.sandboxes.beginCreate();
console.log("Sandbox ID:", operation.resourceId);
@y
```typescript
const operation = await client.sandboxes.beginCreate();
console.log("Sandbox ID:", operation.resourceId);
@z

@x
const sandbox = await operation.wait();
console.log(sandbox.status);
```
@y
const sandbox = await operation.wait();
console.log(sandbox.status);
```
@z

@x
If the API reports a failed operation, `operation.wait()` throws an
`OperationError`.
@y
If the API reports a failed operation, `operation.wait()` throws an
`OperationError`.
@z

@x
{{< /tab >}}
{{< /tabs >}}
@y
{{< /tab >}}
{{< /tabs >}}
@z

@x
If you cancel the wait, call it again with a fresh Go context or a fresh
`AbortSignal` in TypeScript. Keep the sandbox ID so you can clean up if the API
accepted the create request.
@y
If you cancel the wait, call it again with a fresh Go context or a fresh
`AbortSignal` in TypeScript. Keep the sandbox ID so you can clean up if the API
accepted the create request.
@z

@x
See [Troubleshooting](../troubleshooting.md) for conditional updates and
requests whose outcome is uncertain.
@y
See [Troubleshooting](../troubleshooting.md) for conditional updates and
requests whose outcome is uncertain.
@z
