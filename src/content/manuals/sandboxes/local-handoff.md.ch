%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Move a sandbox between local and cloud
linkTitle: Moving between environments
description: See which files and tools move with your sandbox, what stays in the source environment, and how to continue work at the destination.
keywords: docker sandboxes, local sandboxes, cloud sandboxes, move, filesystem snapshot, workspace
@y
title: Move a sandbox between local and cloud
linkTitle: Moving between environments
description: See which files and tools move with your sandbox, what stays in the source environment, and how to continue work at the destination.
keywords: docker sandboxes, local sandboxes, cloud sandboxes, move, filesystem snapshot, workspace
@z

@x
You can take a sandbox you've set up on your computer to the cloud, or bring a
cloud sandbox back to your machine. A move captures a snapshot of the sandbox
filesystem and uses that snapshot to create another sandbox at the destination.
The original sandbox stays in place. Changes to either copy after the move
don't carry over to the other.
@y
You can take a sandbox you've set up on your computer to the cloud, or bring a
cloud sandbox back to your machine. A move captures a snapshot of the sandbox
filesystem and uses that snapshot to create another sandbox at the destination.
The original sandbox stays in place. Changes to either copy after the move
don't carry over to the other.
@z

@x
## What happens to the original sandbox?
@y
## What happens to the original sandbox?
@z

@x
Moving to the cloud stops the local sandbox. You can [reopen it by name](/manuals/sandboxes-cli/usage.md#start-stop-and-remove)
when you want to work locally again. After moving in the other direction,
check `sbx --cloud ls`. If the cloud sandbox is still running,
[stop it](/manuals/sandboxes-cli/cloud/usage.md#stop-or-remove-a-sandbox)
to avoid further pay-as-you-go compute charges.
@y
Moving to the cloud stops the local sandbox. You can [reopen it by name](/manuals/sandboxes-cli/usage.md#start-stop-and-remove)
when you want to work locally again. After moving in the other direction,
check `sbx --cloud ls`. If the cloud sandbox is still running,
[stop it](/manuals/sandboxes-cli/cloud/usage.md#stop-or-remove-a-sandbox)
to avoid further pay-as-you-go compute charges.
@z

@x
## Which files move with you?
@y
## Which files move with you?
@z

@x
Tools you've installed and files you've saved on the sandbox filesystem travel
together. For example, if you cloned a repository inside the sandbox, the
snapshot includes the checkout and your uncommitted changes.
@y
Tools you've installed and files you've saved on the sandbox filesystem travel
together. For example, if you cloned a repository inside the sandbox, the
snapshot includes the checkout and your uncommitted changes.
@z

@x
If you [mounted a directory from your computer](workspaces.md#share-a-directory-from-your-computer), the
agent can edit the project, but the files stay on your computer when you
move the sandbox. The snapshot also excludes checkouts in local clone-mode
volumes and files on attached cloud volumes. To take those files with you,
push your changes to a Git remote or copy the files you need. See
[Keep your files](lifecycle.md#keep-your-files) for options by storage type.
@y
If you [mounted a directory from your computer](workspaces.md#share-a-directory-from-your-computer), the
agent can edit the project, but the files stay on your computer when you
move the sandbox. The snapshot also excludes checkouts in local clone-mode
volumes and files on attached cloud volumes. To take those files with you,
push your changes to a Git remote or copy the files you need. See
[Keep your files](lifecycle.md#keep-your-files) for options by storage type.
@z

@x
## Continue at the destination
@y
## Continue at the destination
@z

@x
Running processes and their memory don't transfer. Start a fresh agent
session at the destination to continue working with the files in the
snapshot. If the agent needs context to continue, save a note about the
remaining work on the sandbox filesystem before the move.
@y
Running processes and their memory don't transfer. Start a fresh agent
session at the destination to continue working with the files in the
snapshot. If the agent needs context to continue, save a note about the
remaining work on the sandbox filesystem before the move.
@z

@x
The destination uses its own [network policies](network-access.md) and
[secret store](credentials/storage.md#what-happens-when-you-move-a-sandbox). Set up any managed credentials your
agent needs there. If a tool wrote credentials to a file inside the sandbox,
remove that file before the move. The snapshot includes it like any other
file.
@y
The destination uses its own [network policies](network-access.md) and
[secret store](credentials/storage.md#what-happens-when-you-move-a-sandbox). Set up any managed credentials your
agent needs there. If a tool wrote credentials to a file inside the sandbox,
remove that file before the move. The snapshot includes it like any other
file.
@z

@x
Use the [CLI move guide](/manuals/sandboxes-cli/cloud/move.md) for commands in
both directions, platform requirements, and details about the source sandbox
after the move. For a worked example, [continue local work in the cloud](/manuals/sandboxes-web/guides/local-handoff.md)
and retrieve the result from a cloud sandbox.
@y
Use the [CLI move guide](/manuals/sandboxes-cli/cloud/move.md) for commands in
both directions, platform requirements, and details about the source sandbox
after the move. For a worked example, [continue local work in the cloud](/manuals/sandboxes-web/guides/local-handoff.md)
and retrieve the result from a cloud sandbox.
@z
