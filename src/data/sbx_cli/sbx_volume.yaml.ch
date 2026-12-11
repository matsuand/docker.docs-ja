%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
name: sbx volume
synopsis: Manage persistent volumes
description: |-
    Manage retained local Kit storage and persistent cloud volumes.
@y
name: sbx volume
synopsis: Manage persistent volumes
description: |-
    Manage retained local Kit storage and persistent cloud volumes.
@z

@x
    Locally, the block volumes a Kit declares with volume@1 belong to a sandbox
    name and survive sandbox removal: a sandbox created under the same name
    reattaches them. Volumes of earlier Kit formats are removed with the sandbox. List them
    with volume ls, and remove them by name with volume rm once the sandbox is
    removed. They are never removed automatically.
@y
    Locally, the block volumes a Kit declares with volume@1 belong to a sandbox
    name and survive sandbox removal: a sandbox created under the same name
    reattaches them. Volumes of earlier Kit formats are removed with the sandbox. List them
    with volume ls, and remove them by name with volume rm once the sandbox is
    removed. They are never removed automatically.
@z

@x
    Local volumes are stored on this host only and are not replicated. Losing
    the host disk, or resetting sbx storage, destroys them.
@y
    Local volumes are stored on this host only and are not replicated. Losing
    the host disk, or resetting sbx storage, destroys them.
@z

@x
    A Kit volume's size is its capacity limit, 512 MiB when the Kit declares
    none. Host disk space is not reserved: the volume takes space as data is
    written, so it can fill before reaching its size when the host disk is full.
@y
    A Kit volume's size is its capacity limit, 512 MiB when the Kit declares
    none. Host disk space is not reserved: the volume takes space as data is
    written, so it can fill before reaching its size when the host disk is full.
@z

@x
    With --cloud, volumes belong to your cloud account. They provide
    persistent storage that survives across sandbox runs. Data is saved as a
    snapshot when a sandbox exits, not continuously synced. If multiple
    sandboxes mount the same volume concurrently, the last sandbox to exit
    wins and its snapshot overwrites the others.
@y
    With --cloud, volumes belong to your cloud account. They provide
    persistent storage that survives across sandbox runs. Data is saved as a
    snapshot when a sandbox exits, not continuously synced. If multiple
    sandboxes mount the same volume concurrently, the last sandbox to exit
    wins and its snapshot overwrites the others.
@z

@x
    Creating and inspecting named volumes requires --cloud.
@y
    Creating and inspecting named volumes requires --cloud.
@z

@x
usage: sbx volume COMMAND
@y
usage: sbx volume COMMAND
@z

% options:

@x help
      usage: help for volume
@y
      usage: volume に関するヘルプを表示します。
@z

% inherited_options:

@x cloud
      usage: |
        Dispatch to Docker Cloud Sandboxes API instead of local sandboxd (supported by a growing set of verbs — run 'sbx --cloud --help' for the current list)
@y
      usage: |
        Dispatch to Docker Cloud Sandboxes API instead of local sandboxd (supported by a growing set of verbs — run 'sbx --cloud --help' for the current list)
@z

@x debug
      usage: Enable debug logging
@y
      usage: デバッグログを有効にします。
@z

% see_also:

@x
    - sbx - Manage AI coding agent sandboxes.
    - sbx volume create - Create a new persistent volume
    - sbx volume inspect - Show volume details
    - sbx volume ls - List persistent volumes
    - sbx volume rm - Remove persistent volumes
@y
    - sbx - Manage AI coding agent sandboxes.
    - sbx volume create - Create a new persistent volume
    - sbx volume inspect - Show volume details
    - sbx volume ls - List persistent volumes
    - sbx volume rm - Remove persistent volumes
@z
