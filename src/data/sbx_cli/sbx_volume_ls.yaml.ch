%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
name: sbx volume ls
synopsis: List persistent volumes
usage: sbx volume ls [flags]
@y
name: sbx volume ls
synopsis: List persistent volumes
usage: sbx volume ls [flags]
@z

% options:

@x help
      usage: help for ls
@y
      usage: ls に関するヘルプを表示します。
@z

@x json
      usage: Output in JSON format
@y
      usage: JSON フォーマットにより出力します。
@z

@x quiet
      usage: Only display volume names
@y
      usage: Only display volume names
@z

@x sandbox
      usage: Limit local volumes to a sandbox name
@y
      usage: Limit local volumes to a sandbox name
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
      sbx volume ls --sandbox my-sandbox
      sbx --cloud volume ls
@y
example: |4-
      sbx volume ls --sandbox my-sandbox
      sbx --cloud volume ls
@z

% see_also:

@x
    - sbx volume - Manage persistent volumes
@y
    - sbx volume - Manage persistent volumes
@z
