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
call `BeginCreate` and then wait for the operation.
@y
A sandbox ID identifies the sandbox. An operation ID identifies a particular
change, such as creating that sandbox. The SDK's blocking lifecycle methods
poll for you. If you need the sandbox ID while creation is still in progress,
call `BeginCreate` and then wait for the operation.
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
If `Wait` is canceled, call it again with a fresh context. Keep the sandbox
ID so you can clean up if the create request was accepted.
@y
If `Wait` is canceled, call it again with a fresh context. Keep the sandbox
ID so you can clean up if the create request was accepted.
@z

@x
See [Troubleshooting](../troubleshooting.md) for conditional updates and
requests whose outcome is uncertain.
@y
See [Troubleshooting](../troubleshooting.md) for conditional updates and
requests whose outcome is uncertain.
@z
