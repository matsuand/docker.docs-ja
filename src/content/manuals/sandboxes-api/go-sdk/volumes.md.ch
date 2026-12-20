%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

% __SUBDIR__ 対応

@x
title: Persistent volumes and local directories
linkTitle: Volumes
description: Reuse files across sandboxes with a managed volume or mount a local directory as the workspace.
keywords: Docker Sandboxes, volumes, persistent storage, Go SDK
@y
title: Persistent volumes and local directories
linkTitle: Volumes
description: Reuse files across sandboxes with a managed volume or mount a local directory as the workspace.
keywords: Docker Sandboxes, volumes, persistent storage, Go SDK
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
Check that your deployment supports creating and attaching managed volumes.
Choose a volume name that's unique in your account and a path the kit declares.
This example combines the shell kit with the Vibe mixin, which declares a volume
at `/home/agent/.vibe`. You can
[resolve the kits](environments.md#preview-a-composition) to check the path.
@y
Check that your deployment supports creating and attaching managed volumes.
Choose a volume name that's unique in your account and a path the kit declares.
This example combines the shell kit with the Vibe mixin, which declares a volume
at `/home/agent/.vibe`. You can
[resolve the kits](environments.md#preview-a-composition) to check the path.
@z

@x
```go
volume, err := client.Volumes.Create(ctx, "vibe-state")
if err != nil {
    return err
}
box, err := client.Sandboxes.Create(ctx,
    sandbox.WithSpecKit("sbx/shell"),
    sandbox.WithSpecKit("sbx/vibe-mixin"),
    sandbox.WithSpecVolume("/home/agent/.vibe", volume.ID()),
)
if err != nil {
    return err
}
fmt.Println(box.ID(), volume.ID())
```
@y
```go
volume, err := client.Volumes.Create(ctx, "vibe-state")
if err != nil {
    return err
}
box, err := client.Sandboxes.Create(ctx,
    sandbox.WithSpecKit("sbx/shell"),
    sandbox.WithSpecKit("sbx/vibe-mixin"),
    sandbox.WithSpecVolume("/home/agent/.vibe", volume.ID()),
)
if err != nil {
    return err
}
fmt.Println(box.ID(), volume.ID())
```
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
Then delete the volume by ID when you no longer need its data. Use
`client.Volumes.Get`, `List`, and `Delete` to find and remove volumes.
Rename a detached volume with `Volume.Update`.
@y
To remove both resources, delete the sandbox first and wait for deletion.
Then delete the volume by ID when you no longer need its data. Use
`client.Volumes.Get`, `List`, and `Delete` to find and remove volumes.
Rename a detached volume with `Volume.Update`.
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
If you mount more than one directory, use `StorageRoleWorkspace` for exactly
one writable directory and `StorageRoleAttachment` for the others. Set
`ReadOnly: true` on any attachment the sandbox only needs to read.
@y
If you mount more than one directory, use `StorageRoleWorkspace` for exactly
one writable directory and `StorageRoleAttachment` for the others. Set
`ReadOnly: true` on any attachment the sandbox only needs to read.
@z
