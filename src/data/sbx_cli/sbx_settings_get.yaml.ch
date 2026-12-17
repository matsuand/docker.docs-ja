%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
name: sbx settings get
synopsis: Get the value of a setting
description: |-
    Print the evaluated value of a setting.
@y
name: sbx settings get
synopsis: Get the value of a setting
description: |-
    Print the evaluated value of a setting.
@z

@x
    Use --format json or --format yaml to show the complete setting record,
    including its source, type, default, and description.
@y
    Use --format json or --format yaml to show the complete setting record,
    including its source, type, default, and description.
@z

@x
usage: sbx settings get KEY [flags]
@y
usage: sbx settings get KEY [flags]
@z

% options:

@x format
      usage: 'Output format: table, json or yaml'
@y
      usage: 'Output format: table, json or yaml'
@z

@x help
      usage: help for get
@y
      usage: get に関するヘルプを表示します。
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
      # Get a setting value
      sbx settings get proxy.daemon
@y
example: |4-
      # Get a setting value
      sbx settings get proxy.daemon
@z

@x
      # Get in JSON format with source info
      sbx settings get --json proxy.daemon
@y
      # Get in JSON format with source info
      sbx settings get --json proxy.daemon
@z

% see_also:

@x
    - sbx settings - Manage Docker Sandboxes settings
@y
    - sbx settings - Manage Docker Sandboxes settings
@z
