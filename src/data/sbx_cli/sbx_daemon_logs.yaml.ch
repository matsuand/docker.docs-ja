%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
name: sbx daemon logs
synopsis: Show the sandboxd daemon log
usage: sbx daemon logs [flags]
@y
name: sbx daemon logs
synopsis: Show the sandboxd daemon log
usage: sbx daemon logs [flags]
@z

% options:

@x follow
      usage: Keep printing new lines until interrupted
@y
      usage: Keep printing new lines until interrupted
@z

@x help
      usage: help for logs
@y
      usage: help for logs
@z

@x tail
      usage: Number of recent lines to show
@y
      usage: Number of recent lines to show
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
      usage: Enable debug logging
@z

@x no-input
      usage: |
        Never prompt; commands that need an answer fail with the command to run instead
@y
      usage: |
        Never prompt; commands that need an answer fail with the command to run instead
@z

@x
example: |4-
      sbx daemon logs
@y
example: |4-
      sbx daemon logs
@z

@x
      # Keep printing new lines
      sbx daemon logs --follow
@y
      # Keep printing new lines
      sbx daemon logs --follow
@z

% see_also:

@x
    - sbx daemon - Manage sandboxd daemon
@y
    - sbx daemon - Manage sandboxd daemon
@z
