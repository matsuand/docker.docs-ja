%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

% __SUBDIR__ 対応

@x
title: Persistent volumes and local directories
linkTitle: Volumes
description: Reuse files across sandboxes with a managed volume or mount a local directory as the workspace.
keywords: Docker Sandboxes, volumes, persistent storage, Go SDK, TypeScript SDK
@y
title: Persistent volumes and local directories
linkTitle: Volumes
description: Reuse files across sandboxes with a managed volume or mount a local directory as the workspace.
keywords: Docker Sandboxes, volumes, persistent storage, Go SDK, TypeScript SDK
@z

@x
A managed volume keeps files after you delete a sandbox. Use one for data
another sandbox needs, such as a build cache or a checkpoint. To move a file
between your application and a sandbox, use the
[file-content API](/reference/api/sandboxes/latest/operations/getSandboxFileContent/).
For local transfers, [install the `sbx` nightly build](../connect.md#local).
@y
A managed volume keeps files after you delete a sandbox. Use one for data
another sandbox needs, such as a build cache or a checkpoint. To move a file
between your application and a sandbox, use the
[file-content API](__SUBDIR__/reference/api/sandboxes/latest/operations/getSandboxFileContent/).
For local transfers, [install the `sbx` nightly build](../connect.md#local).
@z

@x
To capture a sandbox for later restore, see
[Create snapshot](/reference/api/sandboxes/latest/operations/createSnapshot/).
@y
To capture a sandbox for later restore, see
[Create snapshot](__SUBDIR__/reference/api/sandboxes/latest/operations/createSnapshot/).
@z

@x
## Create a volume and mount it with a kit
@y
## Create a volume and mount it with a kit
@z

@x
[Check that your deployment supports creating and attaching managed volumes](../cloud-vs-local.md#check-your-target).
A kit must declare a volume at the mount path. Every kit that declares that
path must mark the volume as optional.
@y
[Check that your deployment supports creating and attaching managed volumes](../cloud-vs-local.md#check-your-target).
A kit must declare a volume at the mount path. Every kit that declares that
path must mark the volume as optional.
@z

@x
Before running the example, replace the placeholder `example/data-mixin`
with your mixin and `/home/agent/data` with its volume path.
[Resolve the kits](environments.md#preview-a-composition) and check that
the volume capability for that path has `optional: true`. Choose a volume
name that's unique in your account.
@y
Before running the example, replace the placeholder `example/data-mixin`
with your mixin and `/home/agent/data` with its volume path.
[Resolve the kits](environments.md#preview-a-composition) and check that
the volume capability for that path has `optional: true`. Choose a volume
name that's unique in your account.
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
volume, err := client.Volumes.Create(ctx, "agent-data")
if err != nil {
    return err
}
box, err := client.Sandboxes.Create(ctx,
    sandbox.WithSpecKit("sbx/shell"),
    sandbox.WithSpecKit("example/data-mixin"),
    sandbox.WithSpecVolume("/home/agent/data", volume.ID()),
)
if err != nil {
    return err
}
fmt.Println(box.ID(), volume.ID())
```
@y
```go
volume, err := client.Volumes.Create(ctx, "agent-data")
if err != nil {
    return err
}
box, err := client.Sandboxes.Create(ctx,
    sandbox.WithSpecKit("sbx/shell"),
    sandbox.WithSpecKit("example/data-mixin"),
    sandbox.WithSpecVolume("/home/agent/data", volume.ID()),
)
if err != nil {
    return err
}
fmt.Println(box.ID(), volume.ID())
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
const volume = await client.volumes.create("agent-data");
console.log("Volume ID:", volume.id);
@y
```typescript
const volume = await client.volumes.create("agent-data");
console.log("Volume ID:", volume.id);
@z

@x
const sandbox = await client.sandboxes.create({
  kits: ["sbx/shell", "example/data-mixin"],
  volumes: [{ path: "/home/agent/data", volumeId: volume.id }],
});
console.log("Sandbox ID:", sandbox.id);
```
@y
const sandbox = await client.sandboxes.create({
  kits: ["sbx/shell", "example/data-mixin"],
  volumes: [{ path: "/home/agent/data", volumeId: volume.id }],
});
console.log("Sandbox ID:", sandbox.id);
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
If sandbox creation fails, the volume still exists. Keep its ID so you can
attach it to another sandbox or delete it.
@y
If sandbox creation fails, the volume still exists. Keep its ID so you can
attach it to another sandbox or delete it.
@z

@x
In Cloud, each sandbox can attach one managed volume. Only one sandbox can
hold a volume at a time, so release the first attachment before reusing it.
@y
In Cloud, each sandbox can attach one managed volume. Only one sandbox can
hold a volume at a time, so release the first attachment before reusing it.
@z

@x
## Reuse or remove the volume
@y
## Reuse or remove the volume
@z

@x
Read and write files at the mount path inside the sandbox. To retrieve those
files in a later sandbox, attach the same volume by ID. An existing attachment
can cause an attach, rename, or delete request to return a conflict.
@y
Read and write files at the mount path inside the sandbox. To retrieve those
files in a later sandbox, attach the same volume by ID. An existing attachment
can cause an attach, rename, or delete request to return a conflict.
@z

@x
To remove both resources, delete the sandbox first and wait for deletion.
Then delete the volume when you no longer need its data.
@y
To remove both resources, delete the sandbox first and wait for deletion.
Then delete the volume when you no longer need its data.
@z

@x
{{< tabs group="sandboxes-sdk" persist=true >}}
{{< tab name="Go" >}}
@y
{{< tabs group="sandboxes-sdk" persist=true >}}
{{< tab name="Go" >}}
@z

@x
Use `client.Volumes.Get`, `List`, and `Delete` to find and remove volumes.
Rename a detached volume with `Volume.Update`.
@y
Use `client.Volumes.Get`, `List`, and `Delete` to find and remove volumes.
Rename a detached volume with `Volume.Update`.
@z

@x
{{< /tab >}}
{{< tab name="TypeScript" >}}
@y
{{< /tab >}}
{{< tab name="TypeScript" >}}
@z

@x
To find a volume, use `await client.volumes.get(volumeId)` or iterate over
`client.volumes.list()`. Rename a detached volume with `await volume.update({ displayName })`.
@y
To find a volume, use `await client.volumes.get(volumeId)` or iterate over
`client.volumes.list()`. Rename a detached volume with `await volume.update({ displayName })`.
@z

@x
```typescript
await sandbox.delete();
await volume.delete();
```
@y
```typescript
await sandbox.delete();
await volume.delete();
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
## Mount a local directory
@y
## Mount a local directory
@z

@x
To work on files from your machine, mount a directory as the workspace
when you create a local sandbox. The sandbox can write to this directory,
so changes are visible on your host.
@y
To work on files from your machine, mount a directory as the workspace
when you create a local sandbox. The sandbox can write to this directory,
so changes are visible on your host.
@z

@x
Use a [local client](../connect.md#local) and specify an absolute path.
This example mounts the current directory.
@y
Use a [local client](../connect.md#local) and specify an absolute path.
This example mounts the current directory.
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
dir, err := os.Getwd()
if err != nil {
    return err
}
box, err := client.Sandboxes.Create(ctx,
    sandbox.WithSpecStorageMount(sandbox.StorageMount{
        Role:     sandbox.StorageRoleWorkspace,
        HostPath: dir,
    }),
)
if err != nil {
    return err
}
fmt.Println(box.ID())
```
@y
```go
dir, err := os.Getwd()
if err != nil {
    return err
}
box, err := client.Sandboxes.Create(ctx,
    sandbox.WithSpecStorageMount(sandbox.StorageMount{
        Role:     sandbox.StorageRoleWorkspace,
        HostPath: dir,
    }),
)
if err != nil {
    return err
}
fmt.Println(box.ID())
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
  storageMounts: [{ role: "workspace", hostPath: process.cwd() }],
});
console.log(sandbox.id);
```
@y
```typescript
const sandbox = await client.sandboxes.create({
  storageMounts: [{ role: "workspace", hostPath: process.cwd() }],
});
console.log(sandbox.id);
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
If you mount more than one directory, choose exactly one writable workspace.
@y
If you mount more than one directory, choose exactly one writable workspace.
@z

@x
{{< tabs group="sandboxes-sdk" persist=true >}}
{{< tab name="Go" >}}
@y
{{< tabs group="sandboxes-sdk" persist=true >}}
{{< tab name="Go" >}}
@z

@x
Use `StorageRoleWorkspace` for the workspace and `StorageRoleAttachment` for
the others. Set `ReadOnly: true` on attachments the sandbox only needs to read.
@y
Use `StorageRoleWorkspace` for the workspace and `StorageRoleAttachment` for
the others. Set `ReadOnly: true` on attachments the sandbox only needs to read.
@z

@x
{{< /tab >}}
{{< tab name="TypeScript" >}}
@y
{{< /tab >}}
{{< tab name="TypeScript" >}}
@z

@x
Use `role: "workspace"` for the workspace and `role: "attachment"` for the
others. Set `readOnly: true` on attachments the sandbox only needs to read.
@y
Use `role: "workspace"` for the workspace and `role: "attachment"` for the
others. Set `readOnly: true` on attachments the sandbox only needs to read.
@z

@x
{{< /tab >}}
{{< /tabs >}}
@y
{{< /tab >}}
{{< /tabs >}}
@z
