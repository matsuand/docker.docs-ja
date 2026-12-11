%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
name: sbx volume rm
synopsis: Remove persistent volumes
description: |-
    Remove persistent volumes by name.
@y
name: sbx volume rm
synopsis: Remove persistent volumes
description: |-
    Remove persistent volumes by name.
@z

@x
    Without --cloud, NAME is a retained local Kit volume as "sbx volume ls"
    lists it. Remove its sandbox first, including a stopped one. The data is
    deleted and cannot be recovered.
@y
    Without --cloud, NAME is a retained local Kit volume as "sbx volume ls"
    lists it. Remove its sandbox first, including a stopped one. The data is
    deleted and cannot be recovered.
@z

@x
    With --cloud, NAME is one cloud volume. Detach the volume before removing
    it.
@y
    With --cloud, NAME is one cloud volume. Detach the volume before removing
    it.
@z

@x
usage: sbx volume rm NAME [NAME...] [flags]
@y
usage: sbx volume rm NAME [NAME...] [flags]
@z

% options:

@x force
      usage: Skip confirmation prompt
@y
      usage: Skip confirmation prompt
@z

@x format
      usage: 'Output format: table, json or yaml'
@y
      usage: 'Output format: table, json or yaml'
@z

@x help
      usage: help for rm
@y
      usage: rm に関するヘルプを表示します。
@z

@x json
      usage: Output in JSON format
@y
      usage: JSON フォーマットにより出力します。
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

@x
example: |4-
      sbx volume rm sandbox-volume-0123abcd
@y
example: |4-
      sbx volume rm sandbox-volume-0123abcd
@z

@x
      # Remove every volume retained for a sandbox
      sbx volume rm $(sbx volume ls -q --sandbox my-sandbox)

      sbx --cloud volume rm my-cache
@y
      # Remove every volume retained for a sandbox
      sbx volume rm $(sbx volume ls -q --sandbox my-sandbox)

      sbx --cloud volume rm my-cache
@z

% see_also:

@x
    - sbx volume - Manage persistent volumes
@y
    - sbx volume - Manage persistent volumes
@z
