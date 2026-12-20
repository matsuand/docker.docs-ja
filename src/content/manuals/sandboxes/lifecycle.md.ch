%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Sandbox lifecycle
description: Understand what happens to an agent, its processes, and your files when you leave, stop, resume, or remove a Docker Sandbox.
keywords: docker sandboxes, sandbox lifecycle, persistence, stop, resume, expiration, workspace
@y
title: Sandbox lifecycle
description: Understand what happens to an agent, its processes, and your files when you leave, stop, resume, or remove a Docker Sandbox.
keywords: docker sandboxes, sandbox lifecycle, persistence, stop, resume, expiration, workspace
@z

@x
Closing a terminal ends your connection to the sandbox. The agent can keep
working as long as the sandbox stays running. If you stop the sandbox, your
files and installed tools are still there when you return.
@y
Closing a terminal ends your connection to the sandbox. The agent can keep
working as long as the sandbox stays running. If you stop the sandbox, your
files and installed tools are still there when you return.
@z

@x
## Sandbox lifetimes
@y
## Sandbox lifetimes
@z

@x
A local sandbox has no expiration timer. It normally stops after its last
session ends. You can
[keep it running in the background](/manuals/sandboxes-cli/usage.md#keep-a-sandbox-running-in-the-background)
to leave a service available between sessions.
@y
A local sandbox has no expiration timer. It normally stops after its last
session ends. You can
[keep it running in the background](/manuals/sandboxes-cli/usage.md#keep-a-sandbox-running-in-the-background)
to leave a service available between sessions.
@z

@x
Disconnecting from a cloud sandbox leaves it running. At creation, you can
choose a time limit (TTL) and what happens when the time runs out: the
sandbox can stop, restart, or be removed. You can also run a cloud sandbox
without a deadline. For example, an agent that listens for incoming work
can stay available while your computer is offline.
@y
Disconnecting from a cloud sandbox leaves it running. At creation, you can
choose a time limit (TTL) and what happens when the time runs out: the
sandbox can stop, restart, or be removed. You can also run a cloud sandbox
without a deadline. For example, an agent that listens for incoming work
can stay available while your computer is offline.
@z

@x
Pay-as-you-go compute is billed for the time the sandbox runs, including
time spent waiting for work. Billing pauses while the sandbox is stopped.
The [sandbox included with sbx +](local-and-cloud.md#choose-cloud-compute)
has no additional compute charge. Choose a lifetime in the
[web console](/manuals/sandboxes-web/sandboxes.md#choose-a-lifetime)
or [with the CLI](/manuals/sandboxes-cli/cloud/lifetimes.md).
@y
Pay-as-you-go compute is billed for the time the sandbox runs, including
time spent waiting for work. Billing pauses while the sandbox is stopped.
The [sandbox included with sbx +](local-and-cloud.md#choose-cloud-compute)
has no additional compute charge. Choose a lifetime in the
[web console](/manuals/sandboxes-web/sandboxes.md#choose-a-lifetime)
or [with the CLI](/manuals/sandboxes-cli/cloud/lifetimes.md).
@z

@x
## Stop and return later
@y
## Stop and return later
@z

@x
When you return to a stopped local sandbox, start the sandbox and rerun any
commands you still need.
@y
When you return to a stopped local sandbox, start the sandbox and rerun any
commands you still need.
@z

@x
Processes in a cloud sandbox pause when you stop the sandbox and continue
when you resume it.
@y
Processes in a cloud sandbox pause when you stop the sandbox and continue
when you resume it.
@z

@x
Use the CLI to manage a [local sandbox](/manuals/sandboxes-cli/usage.md#start-stop-and-remove)
or a [cloud sandbox](/manuals/sandboxes-cli/cloud/usage.md#stop-or-remove-a-sandbox).
You can also manage cloud sandboxes [in the web console](/manuals/sandboxes-web/sandboxes.md#manage-the-lifecycle).
@y
Use the CLI to manage a [local sandbox](/manuals/sandboxes-cli/usage.md#start-stop-and-remove)
or a [cloud sandbox](/manuals/sandboxes-cli/cloud/usage.md#stop-or-remove-a-sandbox).
You can also manage cloud sandboxes [in the web console](/manuals/sandboxes-web/sandboxes.md#manage-the-lifecycle).
@z

@x
## Maintenance restarts
@y
## Maintenance restarts
@z

@x
A cloud sandbox can pause for maintenance and resume on another host without
advance notice. The sandbox keeps its ID, name, files, and deadline. Running
processes usually resume from memory, but the clock inside the sandbox jumps
forward by the length of the pause.
@y
A cloud sandbox can pause for maintenance and resume on another host without
advance notice. The sandbox keeps its ID, name, files, and deadline. Running
processes usually resume from memory, but the clock inside the sandbox jumps
forward by the length of the pause.
@z

@x
Open network connections close, and published endpoints are unavailable
during the restart. For a long-running agent, configure clients to reconnect
and save progress so the agent can start again if necessary.
@y
Open network connections close, and published endpoints are unavailable
during the restart. For a long-running agent, configure clients to reconnect
and save progress so the agent can start again if necessary.
@z

@x
## Keep your files
@y
## Keep your files
@z

@x
Removing a sandbox deletes its filesystem. Where you [keep your project
files](workspaces.md) determines which changes survive removal. If your cloud sandbox is
[configured for deletion on timeout](/manuals/sandboxes-cli/cloud/lifetimes.md#set-a-deadline),
save any work you need before it expires. A host failure can also cause a
cloud sandbox to lose its memory and filesystem. Push commits or copy
important results to external storage as the agent works.
@y
Removing a sandbox deletes its filesystem. Where you [keep your project
files](workspaces.md) determines which changes survive removal. If your cloud sandbox is
[configured for deletion on timeout](/manuals/sandboxes-cli/cloud/lifetimes.md#set-a-deadline),
save any work you need before it expires. A host failure can also cause a
cloud sandbox to lose its memory and filesystem. Push commits or copy
important results to external storage as the agent works.
@z

@x
| Where the agent worked | How to retain your work |
| --- | --- |
| In a directory mounted from your computer | You'll find the edits in the same directory on your computer. |
| In a private checkout created with local clone mode | Commit your changes and [fetch the branch on your computer](/manuals/sandboxes-cli/workflows/git.md) or push it to a remote. |
| In the sandbox's own filesystem | Copy files from the [local](/manuals/sandboxes-cli/usage.md#copy-files-between-host-and-sandbox) or [cloud sandbox](/manuals/sandboxes-cli/cloud/usage.md#transfer-files), or push commits to a Git remote. |
| On a persistent volume | Keep the volume to reuse its contents. Check which [local kit volumes survive removal](/manuals/sandboxes-cli/use-kits.md#keep-kit-data-when-recreating-a-sandbox). An experimental [cloud volume](/manuals/sandboxes-cli/cloud/usage.md#use-persistent-volumes) saves a snapshot when its sandbox exits. |
@y
| Where the agent worked | How to retain your work |
| --- | --- |
| In a directory mounted from your computer | You'll find the edits in the same directory on your computer. |
| In a private checkout created with local clone mode | Commit your changes and [fetch the branch on your computer](/manuals/sandboxes-cli/workflows/git.md) or push it to a remote. |
| In the sandbox's own filesystem | Copy files from the [local](/manuals/sandboxes-cli/usage.md#copy-files-between-host-and-sandbox) or [cloud sandbox](/manuals/sandboxes-cli/cloud/usage.md#transfer-files), or push commits to a Git remote. |
| On a persistent volume | Keep the volume to reuse its contents. Check which [local kit volumes survive removal](/manuals/sandboxes-cli/use-kits.md#keep-kit-data-when-recreating-a-sandbox). An experimental [cloud volume](/manuals/sandboxes-cli/cloud/usage.md#use-persistent-volumes) saves a snapshot when its sandbox exits. |
@z

@x
## Scheduled runs
@y
## Scheduled runs
@z

@x
A schedule runs a prompt or command at the interval you choose. Each run
starts a fresh cloud sandbox from the saved kit and settings. When the task
finishes or reaches its time limit, the sandbox and its files are deleted.
@y
A schedule runs a prompt or command at the interval you choose. Each run
starts a fresh cloud sandbox from the saved kit and settings. When the task
finishes or reaches its time limit, the sandbox and its files are deleted.
@z

@x
Have the agent save results outside the sandbox before the run ends. For
example, a scheduled review can post its findings to a GitHub issue.
@y
Have the agent save results outside the sandbox before the run ends. For
example, a scheduled review can post its findings to a GitHub issue.
@z

@x
Create a schedule with the [CLI](/manuals/sandboxes-cli/cloud/schedules.md)
or in the [web console](/manuals/sandboxes-web/schedules.md).
@y
Create a schedule with the [CLI](/manuals/sandboxes-cli/cloud/schedules.md)
or in the [web console](/manuals/sandboxes-web/schedules.md).
@z

@x
## Triggered runs
@y
## Triggered runs
@z

@x
A [webhook trigger](/manuals/sandboxes-web/triggers.md) runs a prompt or
command when another service sends an event. The first run starts a fresh
cloud sandbox. Related runs share that sandbox.
@y
A [webhook trigger](/manuals/sandboxes-web/triggers.md) runs a prompt or
command when another service sends an event. The first run starts a fresh
cloud sandbox. Related runs share that sandbox.
@z

@x
The sandbox stops when no work is queued and resumes with its files intact
for the next related run. The sandbox and its files are deleted when the
sender signals that the work is complete or when the
[maximum lifetime for related runs](/manuals/sandboxes-web/triggers.md#how-long-files-are-available)
expires.
@y
The sandbox stops when no work is queued and resumes with its files intact
for the next related run. The sandbox and its files are deleted when the
sender signals that the work is complete or when the
[maximum lifetime for related runs](/manuals/sandboxes-web/triggers.md#how-long-files-are-available)
expires.
@z
