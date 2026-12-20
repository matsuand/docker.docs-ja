%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Move a sandbox
description: Transfer a Docker Sandbox filesystem between local and cloud environments and understand which state, files, policies, and secrets remain behind.
keywords: docker sandboxes, sbx move, cloud sandbox, local sandbox, migrate sandbox
@y
title: Move a sandbox
description: Transfer a Docker Sandbox filesystem between local and cloud environments and understand which state, files, policies, and secrets remain behind.
keywords: docker sandboxes, sbx move, cloud sandbox, local sandbox, migrate sandbox
@z

@x
The `sbx move` command transfers a filesystem snapshot between a local sandbox
and a cloud sandbox. Use it to continue working in the other environment
from a snapshot of your files. Running processes and memory don't transfer.
@y
The `sbx move` command transfers a filesystem snapshot between a local sandbox
and a cloud sandbox. Use it to continue working in the other environment
from a snapshot of your files. Running processes and memory don't transfer.
@z

@x
## Transfer behavior
@y
## Transfer behavior
@z

@x
A move performs the following operations:
@y
A move performs the following operations:
@z

@x
1. Captures the source sandbox filesystem as a template image
2. Transfers the image across the local and cloud boundary
3. Creates a destination sandbox from the image
@y
1. Captures the source sandbox filesystem as a template image
2. Transfers the image across the local and cloud boundary
3. Creates a destination sandbox from the image
@z

@x
The destination gets a different sandbox ID. The source isn't deleted, and
changes made to either sandbox after the move aren't synchronized. Verify the
destination before removing the source.
@y
The destination gets a different sandbox ID. The source isn't deleted, and
changes made to either sandbox after the move aren't synchronized. Verify the
destination before removing the source.
@z

@x
### Files and credentials
@y
### Files and credentials
@z

@x
> [!IMPORTANT]
>
> Managed secrets aren't copied from the source secret store. Credentials
> written inside a sandbox by an agent's interactive sign-in are ordinary
> filesystem files and are included in the snapshot. Remove in-sandbox
> credentials before moving a sandbox.
@y
> [!IMPORTANT]
>
> Managed secrets aren't copied from the source secret store. Credentials
> written inside a sandbox by an agent's interactive sign-in are ordinary
> filesystem files and are included in the snapshot. Remove in-sandbox
> credentials before moving a sandbox.
@z

@x
Moving transfers filesystem data stored in the sandbox container. It doesn't
transfer:
@y
Moving transfers filesystem data stored in the sandbox container. It doesn't
transfer:
@z

@x
- Running processes, memory, or open sockets
- Local workspace mounts, bind mounts, or clone-mode volumes
- Managed secrets from the source secret store
- Other resources attached outside the sandbox filesystem
@y
- Running processes, memory, or open sockets
- Local workspace mounts, bind mounts, or clone-mode volumes
- Managed secrets from the source secret store
- Other resources attached outside the sandbox filesystem
@z

@x
## Before you move
@y
## Before you move
@z

@x
### Check platform compatibility
@y
### Check platform compatibility
@z

@x
The snapshot retains the source sandbox's platform. The destination must
support the same platform because `sbx move` doesn't convert between
`linux/amd64` and `linux/arm64`. For a local-to-cloud move, your cloud account
must support the local sandbox's platform. For a cloud-to-local move, create
the cloud sandbox with `--platform linux/amd64` or `--platform linux/arm64`
to match your local sandbox runtime. The CLI checks compatibility before
transferring the snapshot.
@y
The snapshot retains the source sandbox's platform. The destination must
support the same platform because `sbx move` doesn't convert between
`linux/amd64` and `linux/arm64`. For a local-to-cloud move, your cloud account
must support the local sandbox's platform. For a cloud-to-local move, create
the cloud sandbox with `--platform linux/amd64` or `--platform linux/arm64`
to match your local sandbox runtime. The CLI checks compatibility before
transferring the snapshot.
@z

@x
### Choose a destination name
@y
### Choose a destination name
@z

@x
Use `--name` to set the exact destination name in either direction.
The name must be available at the destination.
If the name is already taken, the command reports an error before confirmation,
source capture, or transfer. Local names are compared case-insensitively. Cloud
names must be available within the source agent's namespace.
@y
Use `--name` to set the exact destination name in either direction.
The name must be available at the destination.
If the name is already taken, the command reports an error before confirmation,
source capture, or transfer. Local names are compared case-insensitively. Cloud
names must be available within the source agent's namespace.
@z

@x
### Confirm or cancel the move
@y
### Confirm or cancel the move
@z

@x
Review the CLI warnings before confirming a move. Use `--force` to skip
confirmation prompts. In a script without an interactive terminal, a move that
needs confirmation fails unless you pass `--force`. The flag keeps the warnings
and has no effect on what transfers.
@y
Review the CLI warnings before confirming a move. Use `--force` to skip
confirmation prompts. In a script without an interactive terminal, a move that
needs confirmation fails unless you pass `--force`. The flag keeps the warnings
and has no effect on what transfers.
@z

@x
If you decline a move confirmation, the move is canceled and the command returns
a nonzero exit status. In a shell command chain using `&&`, commands after
`sbx move` won't run when you decline.
@y
If you decline a move confirmation, the move is canceled and the command returns
a nonzero exit status. In a shell command chain using `&&`, commands after
`sbx move` won't run when you decline.
@z

@x
## Move from local to cloud
@y
## Move from local to cloud
@z

@x
Move a local sandbox to the cloud:
@y
Move a local sandbox to the cloud:
@z

@x
```console
$ sbx move local-project --to cloud
```
@y
```console
$ sbx move local-project --to cloud
```
@z

@x
The `move` command spans both backends, so don't add the global `--cloud` flag.
Without `--name`, the cloud destination gets an automatically generated name
with a short unique suffix. Use `--name` to set the exact destination name:
@y
The `move` command spans both backends, so don't add the global `--cloud` flag.
Without `--name`, the cloud destination gets an automatically generated name
with a short unique suffix. Use `--name` to set the exact destination name:
@z

@x
```console
$ sbx move local-project --to cloud --name cloud-project
```
@y
```console
$ sbx move local-project --to cloud --name cloud-project
```
@z

@x
### Workspace files
@y
### Workspace files
@z

@x
Local workspace files are mounted outside the sandbox filesystem and don't
appear in the cloud destination. When the source has a workspace, the CLI
warns and asks for confirmation. Using `--force` doesn't include those files.
@y
Local workspace files are mounted outside the sandbox filesystem and don't
appear in the cloud destination. When the source has a workspace, the CLI
warns and asks for confirmation. Using `--force` doesn't include those files.
@z

@x
### Network rules and ports
@y
### Network rules and ports
@z

@x
The destination uses cloud network policy and the network rules of the
sandbox's kit, or of its built-in agent, as `sbx --cloud create` does. Network
rules you added locally don't transfer. If the local source has HTTP method or
path restrictions, the CLI warns and asks for confirmation because those
restrictions won't apply in the cloud. `--force` skips the prompt but retains
the warning.
@y
The destination uses cloud network policy and the network rules of the
sandbox's kit, or of its built-in agent, as `sbx --cloud create` does. Network
rules you added locally don't transfer. If the local source has HTTP method or
path restrictions, the CLI warns and asks for confirmation because those
restrictions won't apply in the cloud. `--force` skips the prompt but retains
the warning.
@z

@x
Published TCP sandbox ports are published on the cloud destination with cloud
URLs. Ports that the cloud refuses are skipped with a warning. Host port
numbers and non-TCP mappings don't transfer.
@y
Published TCP sandbox ports are published on the cloud destination with cloud
URLs. Ports that the cloud refuses are skipped with a warning. Host port
numbers and non-TCP mappings don't transfer.
@z

@x
### Credentials and resources
@y
### Credentials and resources
@z

@x
The destination can use applicable credentials that already exist in the cloud
secret store. Credentials in the local secret store don't transfer.
@y
The destination can use applicable credentials that already exist in the cloud
secret store. Credentials in the local secret store don't transfer.
@z

@x
The CLI rounds the source's recorded CPU and memory limits up to a supported
[cloud size](usage.md#choose-resources-and-platform). Missing limits use cloud
defaults with a warning. Limits above the largest cloud size prevent the move.
The `move` command has no `--cpus` or `--memory` overrides. Resource sizing
doesn't guarantee the same performance as the source; check your workload on
the destination before removing the source.
@y
The CLI rounds the source's recorded CPU and memory limits up to a supported
[cloud size](usage.md#choose-resources-and-platform). Missing limits use cloud
defaults with a warning. Limits above the largest cloud size prevent the move.
The `move` command has no `--cpus` or `--memory` overrides. Resource sizing
doesn't guarantee the same performance as the source; check your workload on
the destination before removing the source.
@z

@x
### Set destination expiration
@y
### Set destination expiration
@z

@x
The cloud destination has an expiration time, even if the local source had
none. Without `--ttl`, it uses the server default, typically one hour. The
move requests that the sandbox stop on expiration when the account and sandbox
support it. Otherwise, it falls back to the server's default timeout action,
which deletes the sandbox.
@y
The cloud destination has an expiration time, even if the local source had
none. Without `--ttl`, it uses the server default, typically one hour. The
move requests that the sandbox stop on expiration when the account and sandbox
support it. Otherwise, it falls back to the server's default timeout action,
which deletes the sandbox.
@z

@x
Set the expiration and action explicitly when moving work you want to retain:
@y
Set the expiration and action explicitly when moving work you want to retain:
@z

@x
```console
$ sbx move local-project --to cloud --ttl 2h --on-timeout stop
```
@y
```console
$ sbx move local-project --to cloud --ttl 2h --on-timeout stop
```
@z

@x
The `stop` action preserves state. An explicit request fails if stopping is
unavailable. Use `--on-timeout delete` to delete on expiration.
@y
The `stop` action preserves state. An explicit request fails if stopping is
unavailable. Use `--on-timeout delete` to delete on expiration.
@z

@x
To restart the destination automatically when it expires, use `restart`:
@y
To restart the destination automatically when it expires, use `restart`:
@z

@x
```console
$ sbx move local-project --to cloud --ttl 4h --on-timeout restart
```
@y
```console
$ sbx move local-project --to cloud --ttl 4h --on-timeout restart
```
@z

@x
The `restart` action stops and immediately starts the destination. If you
specify `--ttl`, it must be at least one hour.
@y
The `restart` action stops and immediately starts the destination. If you
specify `--ttl`, it must be at least one hour.
@z

@x
These flags apply only to moves to the cloud. After the move, inspect or extend
the expiration with [`sbx --cloud ttl`](lifetimes.md#check-or-extend-a-deadline).
@y
These flags apply only to moves to the cloud. After the move, inspect or extend
the expiration with [`sbx --cloud ttl`](lifetimes.md#check-or-extend-a-deadline).
@z

@x
### Source sandbox state
@y
### Source sandbox state
@z

@x
A local-to-cloud move stops the local source while capturing its filesystem.
The source isn't deleted. Remove it separately after verifying the cloud
destination.
@y
A local-to-cloud move stops the local source while capturing its filesystem.
The source isn't deleted. Remove it separately after verifying the cloud
destination.
@z

@x
## Move from cloud to local
@y
## Move from cloud to local
@z

@x
Move a cloud sandbox to the local runtime by ID or name. Review the notice
about the destination network policy and confirm the move:
@y
Move a cloud sandbox to the local runtime by ID or name. Review the notice
about the destination network policy and confirm the move:
@z

@x
```console
$ sbx move cloud-project --to local --name local-copy
```
@y
```console
$ sbx move cloud-project --to local --name local-copy
```
@z

@x
This direction requires a machine that meets the local sandbox requirements
because the command imports the snapshot and creates a local sandbox.
Layer reuse during download can require up to 32 GiB of temporary host disk
space in addition to the local runtime's image storage.
@y
This direction requires a machine that meets the local sandbox requirements
because the command imports the snapshot and creates a local sandbox.
Layer reuse during download can require up to 32 GiB of temporary host disk
space in addition to the local runtime's image storage.
@z

@x
### Network rules and ports
@y
### Network rules and ports
@z

@x
The local destination starts with the host's default network policy. Cloud
network rules aren't copied back to the local runtime.
@y
The local destination starts with the host's default network policy. Cloud
network rules aren't copied back to the local runtime.
@z

@x
Published TCP ports are saved on the local sandbox and bound to loopback while
it runs. Host port numbers can change after a restart. Run
`sbx port ls local-copy` to see the bindings.
@y
Published TCP ports are saved on the local sandbox and bound to loopback while
it runs. Host port numbers can change after a restart. Run
`sbx port ls local-copy` to see the bindings.
@z

@x
### Files and resources
@y
### Files and resources
@z

@x
The move doesn't create a host workspace. Use `sbx cp` to copy files from the
local sandbox to your host. Attached cloud volumes and environment variables
don't transfer. The local destination uses local CPU and memory defaults.
@y
The move doesn't create a host workspace. Use `sbx cp` to copy files from the
local sandbox to your host. Attached cloud volumes and environment variables
don't transfer. The local destination uses local CPU and memory defaults.
@z

@x
### Source sandbox state
@y
### Source sandbox state
@z

@x
After creating the local destination, the move attempts to stop the cloud
source. This is a best-effort operation: the source can remain running if it
can't be stopped, and the move can return before the stop finishes. Check
`sbx --cloud ls` for its state. A cloud source with no agent is left running.
Check its expiration if it remains running. To remove the source yourself,
use `sbx --cloud rm`.
@y
After creating the local destination, the move attempts to stop the cloud
source. This is a best-effort operation: the source can remain running if it
can't be stopped, and the move can return before the stop finishes. Check
`sbx --cloud ls` for its state. A cloud source with no agent is left running.
Check its expiration if it remains running. To remove the source yourself,
use `sbx --cloud rm`.
@z

@x
## Verify the result
@y
## Verify the result
@z

@x
List both backends after the move:
@y
List both backends after the move:
@z

@x
```console
$ sbx ls
$ sbx --cloud ls
```
@y
```console
$ sbx ls
$ sbx --cloud ls
```
@z

@x
Inspect the destination filesystem and verify its credentials, ports, volumes,
and other environment-specific resources before removing the source. Configure
anything that didn't carry over.
@y
Inspect the destination filesystem and verify its credentials, ports, volumes,
and other environment-specific resources before removing the source. Configure
anything that didn't carry over.
@z
