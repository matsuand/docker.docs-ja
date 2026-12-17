%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

% __SUBDIR__ 対応

@x
title: Sandbox lifecycle
linkTitle: Lifecycle
description: Create, find, stop, start, and remove local and Cloud sandboxes.
keywords: Docker Sandboxes, lifecycle, HTTP API, Go SDK
@y
title: Sandbox lifecycle
linkTitle: Lifecycle
description: Create, find, stop, start, and remove local and Cloud sandboxes.
keywords: Docker Sandboxes, lifecycle, HTTP API, Go SDK
@z

@x
Save the sandbox ID when you create a sandbox. You can use it to find the
same sandbox from another request or application process.
@y
Save the sandbox ID when you create a sandbox. You can use it to find the
same sandbox from another request or application process.
@z

@x
## Create and find a sandbox
@y
## Create and find a sandbox
@z

@x
Use a [local or Cloud client](../connect.md) to create a sandbox.
`Create` waits until the sandbox is running and returns a handle.
To choose what runs inside it, see [Kits and environments](environments.md).
@y
Use a [local or Cloud client](../connect.md) to create a sandbox.
`Create` waits until the sandbox is running and returns a handle.
To choose what runs inside it, see [Kits and environments](environments.md).
@z

@x
```go
box, err := client.Sandboxes.Create(ctx,
    sandbox.WithCreateDisplayName("build-worker"),
)
if err != nil {
    return err
}
fmt.Println(box.ID(), box.Status())
```
@y
```go
box, err := client.Sandboxes.Create(ctx,
    sandbox.WithCreateDisplayName("build-worker"),
)
if err != nil {
    return err
}
fmt.Println(box.ID(), box.Status())
```
@z

@x
Save the ID and pass it to `client.Sandboxes.Get(ctx, id)` to find the same
sandbox later, even if someone renames it.
@y
Save the ID and pass it to `client.Sandboxes.Get(ctx, id)` to find the same
sandbox later, even if someone renames it.
@z

@x
If you only know the name, use
`client.Sandboxes.GetByDisplayName(ctx, "build-worker")`. It returns
`sandbox.ErrNotFound` if there's no exact match and
`sandbox.ErrDisplayNameNotUnique` if more than one sandbox matches.
@y
If you only know the name, use
`client.Sandboxes.GetByDisplayName(ctx, "build-worker")`. It returns
`sandbox.ErrNotFound` if there's no exact match and
`sandbox.ErrDisplayNameNotUnique` if more than one sandbox matches.
@z

@x
## List sandboxes
@y
## List sandboxes
@z

@x
Filter by status to list running sandboxes. As you loop over the
results, the SDK fetches each page. For an application that presents pages
of its own, use `client.Sandboxes.ListPage`.
@y
Filter by status to list running sandboxes. As you loop over the
results, the SDK fetches each page. For an application that presents pages
of its own, use `client.Sandboxes.ListPage`.
@z

@x
```go
for box, err := range client.Sandboxes.List(ctx, sandbox.ListSandboxesOptions{
    Status: sandbox.SandboxStatusRunning,
}) {
    if err != nil {
        return err
    }
    fmt.Println(box.ID(), box.DisplayName())
}
```
@y
```go
for box, err := range client.Sandboxes.List(ctx, sandbox.ListSandboxesOptions{
    Status: sandbox.SandboxStatusRunning,
}) {
    if err != nil {
        return err
    }
    fmt.Println(box.ID(), box.DisplayName())
}
```
@z

@x
## Stop, restart, or delete
@y
## Stop, restart, or delete
@z

@x
Before you stop a sandbox, consider what happens to any work in progress.
@y
Before you stop a sandbox, consider what happens to any work in progress.
@z

@x
- **Local** — Stopping the sandbox ends all running processes and keeps
  the files. If you stop a build, you need to run it again after you start
  the sandbox.
- **Cloud** — Stopping the sandbox hibernates it. When you start it again,
  processes resume with their memory and files intact.
@y
- **Local** — Stopping the sandbox ends all running processes and keeps
  the files. If you stop a build, you need to run it again after you start
  the sandbox.
- **Cloud** — Stopping the sandbox hibernates it. When you start it again,
  processes resume with their memory and files intact.
@z

@x
Delete the sandbox when you're done. To keep selected files independently,
store them on a
[volume](volumes.md). In Cloud, you can also
[take a snapshot](/reference/api/sandboxes/latest/operations/createSnapshot/)
to create another sandbox from that state.
@y
Delete the sandbox when you're done. To keep selected files independently,
store them on a
[volume](volumes.md). In Cloud, you can also
[take a snapshot](__SUBDIR__/reference/api/sandboxes/latest/operations/createSnapshot/)
to create another sandbox from that state.
@z

@x
| Action | Go method |
| --- | --- |
| Stop | `box.Stop(ctx)` |
| Start | `box.Start(ctx)` |
| Reset the Cloud deadline | `box.RenewTimeout(ctx, duration)` |
| Delete a disposable running sandbox | `box.Delete(ctx)` |
@y
| Action | Go method |
| --- | --- |
| Stop | `box.Stop(ctx)` |
| Start | `box.Start(ctx)` |
| Reset the Cloud deadline | `box.RenewTimeout(ctx, duration)` |
| Delete a disposable running sandbox | `box.Delete(ctx)` |
@z

@x
In Cloud, `RenewTimeout` sets the deadline to the current time plus the
duration you specify. Local sandboxes have no deadline, so the local daemon
accepts the request without changing the sandbox.
@y
In Cloud, `RenewTimeout` sets the deadline to the current time plus the
duration you specify. Local sandboxes have no deadline, so the local daemon
accepts the request without changing the sandbox.
@z

@x
If the operation context can be canceled before cleanup runs, give cleanup
its own context with a deadline.
@y
If the operation context can be canceled before cleanup runs, give cleanup
its own context with a deadline.
@z

@x
## Check a stopped sandbox
@y
## Check a stopped sandbox
@z

@x
To check the status without starting the sandbox, call
`client.Sandboxes.Get(ctx, id)` and read `box.Status()` on the returned handle.
@y
To check the status without starting the sandbox, call
`client.Sandboxes.Get(ctx, id)` and read `box.Status()` on the returned handle.
@z

@x
Process and file requests can start the sandbox, even if you only list
processes or read a file. The local daemon starts it automatically. In Cloud,
the sandbox resumes only if auto-resume is enabled. You can't change that
setting through `/v0`. If it's off, call `box.Start(ctx)` first.
@y
Process and file requests can start the sandbox, even if you only list
processes or read a file. The local daemon starts it automatically. In Cloud,
the sandbox resumes only if auto-resume is enabled. You can't change that
setting through `/v0`. If it's off, call `box.Start(ctx)` first.
@z
