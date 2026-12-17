%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
name: sbx daemon log-level
synopsis: Show or change sandboxd's per-category log levels
usage: sbx daemon log-level [COMMAND]
@y
name: sbx daemon log-level
synopsis: Show or change sandboxd's per-category log levels
usage: sbx daemon log-level [COMMAND]
@z

% options:

@x help
      usage: help for log-level
@y
      usage: log-level に関するヘルプを表示します。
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
example: '  sbx daemon log-level'
@y
example: '  sbx daemon log-level'
@z

% see_also:

@x
    - sbx daemon - Manage sandboxd daemon
    - 'sbx daemon log-level set - Set a category''s log level (target: proxy, general, or all)'
@y
    - sbx daemon - Manage sandboxd daemon
    - 'sbx daemon log-level set - Set a category''s log level (target: proxy, general, or all)'
@z
