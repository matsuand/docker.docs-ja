%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Workspaces and files
description: Choose how to share project files with a sandbox, where the agent's edits go, and how to keep your work.
keywords: docker sandboxes, workspace, files, directories, mounts, Git, clone mode
@y
title: Workspaces and files
description: Choose how to share project files with a sandbox, where the agent's edits go, and how to keep your work.
keywords: docker sandboxes, workspace, files, directories, mounts, Git, clone mode
@z

@x
A workspace is a directory where the agent works on your files. You can
share a directory from your computer with a local sandbox, or keep the files
inside the sandbox. The directory can contain a Git repository, a few scripts,
or any other files the agent needs.
@y
A workspace is a directory where the agent works on your files. You can
share a directory from your computer with a local sandbox, or keep the files
inside the sandbox. The directory can contain a Git repository, a few scripts,
or any other files the agent needs.
@z

@x
## Share a directory from your computer
@y
## Share a directory from your computer
@z

@x
When you create a local sandbox with `sbx run`, the CLI shares your current
directory by default. Sharing a directory this way is called *mounting* it.
The agent and your editor see the same files. You can follow the agent's
edits as they happen and review them before you run the code.
@y
When you create a local sandbox with `sbx run`, the CLI shares your current
directory by default. Sharing a directory this way is called *mounting* it.
The agent and your editor see the same files. You can follow the agent's
edits as they happen and review them before you run the code.
@z

@x
The agent can also delete files and read hidden files such as `.env`. Choose
a directory that contains only files you're comfortable sharing. Removing
the sandbox leaves the directory on your computer, including any changes
the agent made.
@y
The agent can also delete files and read hidden files such as `.env`. Choose
a directory that contains only files you're comfortable sharing. Removing
the sandbox leaves the directory on your computer, including any changes
the agent made.
@z

@x
You can [choose a different directory](/manuals/sandboxes-cli/usage.md#choose-a-workspace)
or [mount additional directories](/manuals/sandboxes-cli/usage.md#multiple-workspaces)
with the CLI.
@y
You can [choose a different directory](/manuals/sandboxes-cli/usage.md#choose-a-workspace)
or [mount additional directories](/manuals/sandboxes-cli/usage.md#multiple-workspaces)
with the CLI.
@z

@x
## Work in a private Git clone
@y
## Work in a private Git clone
@z

@x
If you'd like to review the agent's changes before applying them to your
working tree, use [clone mode](/manuals/sandboxes-cli/usage.md#clone-mode)
when you create a local sandbox. The agent edits a separate clone on a
volume attached to the sandbox.
@y
If you'd like to review the agent's changes before applying them to your
working tree, use [clone mode](/manuals/sandboxes-cli/usage.md#clone-mode)
when you create a local sandbox. The agent edits a separate clone on a
volume attached to the sandbox.
@z

@x
The original repository remains mounted read-only. The agent can still
read untracked files and files listed in `.gitignore`. To keep the agent's
work, commit the changes in the clone and [fetch the branch on your
computer](/manuals/sandboxes-cli/workflows/git.md#clone-mode) or push it to a
remote before removing the sandbox.
@y
The original repository remains mounted read-only. The agent can still
read untracked files and files listed in `.gitignore`. To keep the agent's
work, commit the changes in the clone and [fetch the branch on your
computer](/manuals/sandboxes-cli/workflows/git.md#clone-mode) or push it to a
remote before removing the sandbox.
@z

@x
## Keep files inside the sandbox
@y
## Keep files inside the sandbox
@z

@x
Cloud sandboxes have their own filesystem and can't mount directories from
your computer. You can also [start a local sandbox without sharing a
directory](/manuals/sandboxes-cli/usage.md#choose-a-workspace).
@y
Cloud sandboxes have their own filesystem and can't mount directories from
your computer. You can also [start a local sandbox without sharing a
directory](/manuals/sandboxes-cli/usage.md#choose-a-workspace).
@z

@x
In either environment, you can copy files into the sandbox or clone a
repository there with `git clone`. When you clone a remote repository into the
sandbox filesystem, the agent can work on that copy without access to
your local checkout.
@y
In either environment, you can copy files into the sandbox or clone a
repository there with `git clone`. When you clone a remote repository into the
sandbox filesystem, the agent can work on that copy without access to
your local checkout.
@z

@x
Files on the sandbox filesystem survive a stop and restart. Before removing
the sandbox, push any commits you want to keep or copy files back to your
computer. See how to transfer files with the CLI for
[local](/manuals/sandboxes-cli/usage.md#copy-files-between-host-and-sandbox)
and [cloud sandboxes](/manuals/sandboxes-cli/cloud/usage.md#transfer-files).
@y
Files on the sandbox filesystem survive a stop and restart. Before removing
the sandbox, push any commits you want to keep or copy files back to your
computer. See how to transfer files with the CLI for
[local](/manuals/sandboxes-cli/usage.md#copy-files-between-host-and-sandbox)
and [cloud sandboxes](/manuals/sandboxes-cli/cloud/usage.md#transfer-files).
@z

@x
## Move work between environments
@y
## Move work between environments
@z

@x
When you [move a sandbox](local-handoff.md), the snapshot includes files on
the sandbox filesystem. Shared directories and attached volumes, including
the private clone in clone mode, stay behind.
@y
When you [move a sandbox](local-handoff.md), the snapshot includes files on
the sandbox filesystem. Shared directories and attached volumes, including
the private clone in clone mode, stay behind.
@z
