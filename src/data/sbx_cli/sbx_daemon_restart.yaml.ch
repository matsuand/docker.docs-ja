%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
name: sbx daemon restart
synopsis: Restart the sandboxd daemon
usage: sbx daemon restart [flags]
@y
name: sbx daemon restart
synopsis: Restart the sandboxd daemon
usage: sbx daemon restart [flags]
@z

% options:

@x help
      usage: help for restart
@y
      usage: restart に関するヘルプを表示します。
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
    - sbx daemon - Manage sandboxd daemon
@y
    - sbx daemon - Manage sandboxd daemon
@z
