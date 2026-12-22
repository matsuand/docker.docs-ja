%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

% __SUBDIR__ 対応

@x
title: Sandbox lifecycle
linkTitle: Lifecycle
description: Name and label sandboxes, check their status, set Cloud timeouts, and stop or delete sandboxes with the Go or TypeScript SDK.
keywords: Docker Sandboxes, lifecycle, HTTP API, Go SDK, TypeScript SDK
@y
title: Sandbox lifecycle
linkTitle: Lifecycle
description: Name and label sandboxes, check their status, set Cloud timeouts, and stop or delete sandboxes with the Go or TypeScript SDK.
keywords: Docker Sandboxes, lifecycle, HTTP API, Go SDK, TypeScript SDK
@z

@x
A sandbox can outlive the program that creates it. Save its ID so another
program can pick up the work, check the sandbox's status, or delete it.
@y
A sandbox can outlive the program that creates it. Save its ID so another
program can pick up the work, check the sandbox's status, or delete it.
@z

@x
## Create and find a sandbox
@y
## Create and find a sandbox
@z

@x
Use a [local or Cloud client](../connect.md) to create a sandbox.
This example creates a sandbox named `build-worker` and prints its ID
and status.
@y
Use a [local or Cloud client](../connect.md) to create a sandbox.
This example creates a sandbox named `build-worker` and prints its ID
and status.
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
{{< /tab >}}
{{< tab name="TypeScript" >}}
@y
{{< /tab >}}
{{< tab name="TypeScript" >}}
@z

@x
```typescript
const sandbox = await client.sandboxes.create({
  displayName: "build-worker",
});
console.log(sandbox.id, sandbox.status);
```
@y
```typescript
const sandbox = await client.sandboxes.create({
  displayName: "build-worker",
});
console.log(sandbox.id, sandbox.status);
```
@z

@x
This example leaves the sandbox running so you can reconnect by ID.
For a temporary sandbox, use `await using` as in the
[quickstart](get-started.md#run-a-command-locally). A handle returned by
`create()` owns the sandbox and deletes it on disposal. A handle returned
by `get()` leaves the sandbox running on disposal.
@y
This example leaves the sandbox running so you can reconnect by ID.
For a temporary sandbox, use `await using` as in the
[quickstart](get-started.md#run-a-command-locally). A handle returned by
`create()` owns the sandbox and deletes it on disposal. A handle returned
by `get()` leaves the sandbox running on disposal.
@z

@x
{{< /tab >}}
{{< /tabs >}}
@y
{{< /tab >}}
{{< /tabs >}}
@z

@x
The SDK waits until the sandbox is running. If you start a service inside
it, check that the service is ready before sending requests to it.
@y
The SDK waits until the sandbox is running. If you start a service inside
it, check that the service is ready before sending requests to it.
@z

@x
### IDs, names, and labels
@y
### IDs, names, and labels
@z

@x
The ID stays the same even if someone renames the sandbox.
@y
The ID stays the same even if someone renames the sandbox.
@z

@x
In Cloud, you can also add labels when you create a sandbox, for example
to record the ID of a CI job. The local daemon in `sbx` v0.57.0 rejects
creation requests that include labels with HTTP `400 Bad Request`.
@y
In Cloud, you can also add labels when you create a sandbox, for example
to record the ID of a CI job. The local daemon in `sbx` v0.57.0 rejects
creation requests that include labels with HTTP `400 Bad Request`.
@z

@x
{{< tabs group="sandboxes-sdk" persist=true >}}
{{< tab name="Go" >}}
@y
{{< tabs group="sandboxes-sdk" persist=true >}}
{{< tab name="Go" >}}
@z

@x
Use `client.Sandboxes.Get(ctx, id)` to find the sandbox by ID.
If you only know the name, use `client.Sandboxes.GetByDisplayName(ctx, "build-worker")`.
It returns `sandbox.ErrNotFound` if there's no exact match and
`sandbox.ErrDisplayNameNotUnique` if more than one sandbox matches.
@y
Use `client.Sandboxes.Get(ctx, id)` to find the sandbox by ID.
If you only know the name, use `client.Sandboxes.GetByDisplayName(ctx, "build-worker")`.
It returns `sandbox.ErrNotFound` if there's no exact match and
`sandbox.ErrDisplayNameNotUnique` if more than one sandbox matches.
@z

@x
In Cloud, pass `sandbox.WithSpecLabels(map[string]string{"job-id": "ci-4821"})`
to `client.Sandboxes.Create`. Read the job ID with `box.Info().Labels["job-id"]`.
@y
In Cloud, pass `sandbox.WithSpecLabels(map[string]string{"job-id": "ci-4821"})`
to `client.Sandboxes.Create`. Read the job ID with `box.Info().Labels["job-id"]`.
@z

@x
{{< /tab >}}
{{< tab name="TypeScript" >}}
@y
{{< /tab >}}
{{< tab name="TypeScript" >}}
@z

@x
Use `await client.sandboxes.get(sandboxId)` to find the sandbox by ID.
If you only know the name, use `await client.sandboxes.getByDisplayName("build-worker")`.
The SDK throws a `SandboxError` with code `not_found` if there's no exact
match and a `DisplayNameNotUniqueError` if more than one sandbox matches.
@y
Use `await client.sandboxes.get(sandboxId)` to find the sandbox by ID.
If you only know the name, use `await client.sandboxes.getByDisplayName("build-worker")`.
The SDK throws a `SandboxError` with code `not_found` if there's no exact
match and a `DisplayNameNotUniqueError` if more than one sandbox matches.
@z

@x
In Cloud, add `labels: { "job-id": "ci-4821" }` to the options you pass to
`client.sandboxes.create`. Read the job ID with `sandbox.info().labels?.["job-id"]`.
@y
In Cloud, add `labels: { "job-id": "ci-4821" }` to the options you pass to
`client.sandboxes.create`. Read the job ID with `sandbox.info().labels?.["job-id"]`.
@z

@x
{{< /tab >}}
{{< /tabs >}}
@y
{{< /tab >}}
{{< /tabs >}}
@z

@x
Cloud supports up to 32 labels per sandbox. To find a sandbox by an external ID,
store the sandbox ID alongside it in your application. The list API can
filter by display name, kit name, and status, but not by label.
@y
Cloud supports up to 32 labels per sandbox. To find a sandbox by an external ID,
store the sandbox ID alongside it in your application. The list API can
filter by display name, kit name, and status, but not by label.
@z

@x
To identify a job running *inside* the sandbox, use a
[process tag](processes.md#find-and-stop-a-background-job).
@y
To identify a job running *inside* the sandbox, use a
[process tag](processes.md#find-and-stop-a-background-job).
@z

@x
## List sandboxes
@y
## List sandboxes
@z

@x
Filter by status to list running sandboxes. As you loop over the
results, the SDK fetches each page. For an application that presents pages
of its own, use `client.Sandboxes.ListPage` in Go or `client.sandboxes.listPage`
in TypeScript.
@y
Filter by status to list running sandboxes. As you loop over the
results, the SDK fetches each page. For an application that presents pages
of its own, use `client.Sandboxes.ListPage` in Go or `client.sandboxes.listPage`
in TypeScript.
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
{{< /tab >}}
{{< tab name="TypeScript" >}}
@y
{{< /tab >}}
{{< tab name="TypeScript" >}}
@z

@x
```typescript
for await (const sandbox of client.sandboxes.list({ status: "running" })) {
  console.log(sandbox.id, sandbox.displayName);
}
```
@y
```typescript
for await (const sandbox of client.sandboxes.list({ status: "running" })) {
  console.log(sandbox.id, sandbox.displayName);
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
List results contain a summary. Refresh the sandbox before reading labels
or other details.
@y
List results contain a summary. Refresh the sandbox before reading labels
or other details.
@z

@x
## Check sandbox status
@y
## Check sandbox status
@z

@x
The SDK caches the last status it received. If another client might have
changed the sandbox, refresh the handle first.
@y
The SDK caches the last status it received. If another client might have
changed the sandbox, refresh the handle first.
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
if err := box.Refresh(ctx); err != nil {
    return err
}
fmt.Println(box.Status(), box.Info().Failure)
```
@y
```go
if err := box.Refresh(ctx); err != nil {
    return err
}
fmt.Println(box.Status(), box.Info().Failure)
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
await sandbox.refresh();
console.log(sandbox.status, sandbox.info().failure);
```
@y
```typescript
await sandbox.refresh();
console.log(sandbox.status, sandbox.info().failure);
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
| Status | What it means |
| --- | --- |
| `creating` | Docker is provisioning the sandbox. |
| `starting` | A stopped sandbox is starting or resuming. |
| `running` | You can run commands in the sandbox. |
| `stopping` | The sandbox is stopping locally or hibernating in Cloud. |
| `stopped` | You can start the sandbox again. |
| `deleting` | Docker accepted the delete request. You can still read the sandbox until removal finishes. |
| `degraded` | Docker lost contact with the runtime. The sandbox may recover or enter the `failed` state. |
| `failed` | The sandbox can't recover. Check the failure information for details. |
| `unspecified` | The API didn't report a known state. |
@y
| Status | What it means |
| --- | --- |
| `creating` | Docker is provisioning the sandbox. |
| `starting` | A stopped sandbox is starting or resuming. |
| `running` | You can run commands in the sandbox. |
| `stopping` | The sandbox is stopping locally or hibernating in Cloud. |
| `stopped` | You can start the sandbox again. |
| `deleting` | Docker accepted the delete request. You can still read the sandbox until removal finishes. |
| `degraded` | Docker lost contact with the runtime. The sandbox may recover or enter the `failed` state. |
| `failed` | The sandbox can't recover. Check the failure information for details. |
| `unspecified` | The API didn't report a known state. |
@z

@x
To track a specific change, such as a request to start a sandbox, [wait
for the operation](operations.md#wait-for-a-mutation).
@y
To track a specific change, such as a request to start a sandbox, [wait
for the operation](operations.md#wait-for-a-mutation).
@z

@x
## Set a timeout
@y
## Set a timeout
@z

@x
Local sandboxes have no deadline. By default, a Cloud sandbox runs for
one hour from creation. Running commands doesn't reset the timer.
At the deadline, Cloud stops sandboxes it can resume and deletes the rest.
@y
Local sandboxes have no deadline. By default, a Cloud sandbox runs for
one hour from creation. Running commands doesn't reset the timer.
At the deadline, Cloud stops sandboxes it can resume and deletes the rest.
@z

@x
If you set only the timeout, Cloud deletes the sandbox at the deadline.
To keep your work, set the action explicitly. This example uses a
[Cloud client](../authentication.md#sdk) to stop a sandbox after two hours.
@y
If you set only the timeout, Cloud deletes the sandbox at the deadline.
To keep your work, set the action explicitly. This example uses a
[Cloud client](../authentication.md#sdk) to stop a sandbox after two hours.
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
box, err := client.Sandboxes.Create(ctx,
    sandbox.WithSpecTimeout(2*time.Hour),
    sandbox.WithSpecOnTimeout(sandbox.OnTimeoutStop),
)
if err != nil {
    return err
}
fmt.Println(box.ID(), box.Info().OnTimeout)
```
@y
```go
box, err := client.Sandboxes.Create(ctx,
    sandbox.WithSpecTimeout(2*time.Hour),
    sandbox.WithSpecOnTimeout(sandbox.OnTimeoutStop),
)
if err != nil {
    return err
}
fmt.Println(box.ID(), box.Info().OnTimeout)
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
const sandbox = await client.sandboxes.create({
  timeoutSeconds: 2 * 60 * 60,
  onTimeout: "stop",
});
console.log(sandbox.id, sandbox.info().onTimeout);
```
@y
```typescript
const sandbox = await client.sandboxes.create({
  timeoutSeconds: 2 * 60 * 60,
  onTimeout: "stop",
});
console.log(sandbox.id, sandbox.info().onTimeout);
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
Choose the action when you create the sandbox.
@y
Choose the action when you create the sandbox.
@z

@x
| Go | TypeScript | What happens at the deadline |
| --- | --- | --- |
| `sandbox.OnTimeoutStop` | `"stop"` | Cloud hibernates the sandbox so you can resume it later. The sandbox must support hibernation. |
| `sandbox.OnTimeoutDelete` | `"delete"` | Cloud deletes the sandbox and its files. Keep data you need in a [managed volume](volumes.md). |
| `sandbox.OnTimeoutRestart` | `"restart"` | Cloud restarts the sandbox. This action requires account permission. |
@y
| Go | TypeScript | What happens at the deadline |
| --- | --- | --- |
| `sandbox.OnTimeoutStop` | `"stop"` | Cloud hibernates the sandbox so you can resume it later. The sandbox must support hibernation. |
| `sandbox.OnTimeoutDelete` | `"delete"` | Cloud deletes the sandbox and its files. Keep data you need in a [managed volume](volumes.md). |
| `sandbox.OnTimeoutRestart` | `"restart"` | Cloud restarts the sandbox. This action requires account permission. |
@z

@x
### Extend a Cloud deadline
@y
### Extend a Cloud deadline
@z

@x
If a running sandbox has 10 minutes left, renew its timeout to give it
30 minutes from the time of the request.
@y
If a running sandbox has 10 minutes left, renew its timeout to give it
30 minutes from the time of the request.
@z

@x
{{< tabs group="sandboxes-sdk" persist=true >}}
{{< tab name="Go" >}}
@y
{{< tabs group="sandboxes-sdk" persist=true >}}
{{< tab name="Go" >}}
@z

@x
Use `box.RenewTimeout(ctx, 30*time.Minute)`.
@y
Use `box.RenewTimeout(ctx, 30*time.Minute)`.
@z

@x
{{< /tab >}}
{{< tab name="TypeScript" >}}
@y
{{< /tab >}}
{{< tab name="TypeScript" >}}
@z

@x
Use `await sandbox.renewTimeout(30 * 60)`. The SDK takes a duration in seconds.
@y
Use `await sandbox.renewTimeout(30 * 60)`. The SDK takes a duration in seconds.
@z

@x
{{< /tab >}}
{{< /tabs >}}
@y
{{< /tab >}}
{{< /tabs >}}
@z

@x
Cloud rejects a request that would shorten the remaining time. Renewing
the timeout keeps the same action. The local daemon accepts the request
without changing the sandbox.
@y
Cloud rejects a request that would shorten the remaining time. Renewing
the timeout keeps the same action. The local daemon accepts the request
without changing the sandbox.
@z

@x
## Stop, restart, or delete
@y
## Stop, restart, or delete
@z

@x
- **Local** — Stopping the sandbox ends all running processes and keeps
  the files. If you interrupt a build, run it again when you restart the
  sandbox.
- **Cloud** — Stopping the sandbox hibernates it. When you start it again,
  processes resume with their memory and files intact.
@y
- **Local** — Stopping the sandbox ends all running processes and keeps
  the files. If you interrupt a build, run it again when you restart the
  sandbox.
- **Cloud** — Stopping the sandbox hibernates it. When you start it again,
  processes resume with their memory and files intact.
@z

@x
Delete the sandbox when you're done. To keep selected files independently,
store them on a [volume](volumes.md). In Cloud, you can also
[take a snapshot](/reference/api/sandboxes/latest/operations/createSnapshot/)
to create another sandbox from that state.
@y
Delete the sandbox when you're done. To keep selected files independently,
store them on a [volume](volumes.md). In Cloud, you can also
[take a snapshot](__SUBDIR__/reference/api/sandboxes/latest/operations/createSnapshot/)
to create another sandbox from that state.
@z

@x
| Action | Go | TypeScript |
| --- | --- | --- |
| Stop | `box.Stop(ctx)` | `await sandbox.stop()` |
| Start | `box.Start(ctx)` | `await sandbox.start()` |
| Delete | `box.Delete(ctx)` | `await sandbox.delete()` |
@y
| Action | Go | TypeScript |
| --- | --- | --- |
| Stop | `box.Stop(ctx)` | `await sandbox.stop()` |
| Start | `box.Start(ctx)` | `await sandbox.start()` |
| Delete | `box.Delete(ctx)` | `await sandbox.delete()` |
@z

@x
If you cancel a request, use a separate context or abort signal for cleanup.
@y
If you cancel a request, use a separate context or abort signal for cleanup.
@z

@x
## Check a stopped sandbox
@y
## Check a stopped sandbox
@z

@x
To check the status without starting the sandbox, [get the sandbox by ID](#ids-names-and-labels)
and [check its status](#check-sandbox-status).
@y
To check the status without starting the sandbox, [get the sandbox by ID](#ids-names-and-labels)
and [check its status](#check-sandbox-status).
@z

@x
Process and file requests can start the sandbox, even if you only list
processes or read a file. The local daemon starts it automatically. In Cloud,
the sandbox resumes only if auto-resume is enabled. You can't change that
setting through `/v0`. If it's off, start the sandbox first.
@y
Process and file requests can start the sandbox, even if you only list
processes or read a file. The local daemon starts it automatically. In Cloud,
the sandbox resumes only if auto-resume is enabled. You can't change that
setting through `/v0`. If it's off, start the sandbox first.
@z
