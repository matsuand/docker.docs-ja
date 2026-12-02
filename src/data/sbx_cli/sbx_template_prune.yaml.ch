%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
name: sbx template prune
synopsis: Remove unused template images
description: |-
    Remove unused digest-only and untagged images from the local image store.
@y
name: sbx template prune
synopsis: Remove unused template images
description: |-
    Remove unused digest-only and untagged images from the local image store.
@z

@x
    Images referenced by running or stopped sandboxes, in-flight operations,
    or retained image dependencies are protected. This does not remove sandboxes.
    Use --all to also remove unused tagged images, including saved templates.
@y
    Images referenced by running or stopped sandboxes, in-flight operations,
    or retained image dependencies are protected. This does not remove sandboxes.
    Use --all to also remove unused tagged images, including saved templates.
@z

@x
    Use --filter until=TIMESTAMP to remove only image references created before
    a timestamp or duration before now. Use --dry-run to preview the selection.
    Images that change or become referenced after confirmation are skipped.
    Space recovery may be delayed by shared layers or runtime leases.
@y
    Use --filter until=TIMESTAMP to remove only image references created before
    a timestamp or duration before now. Use --dry-run to preview the selection.
    Images that change or become referenced after confirmation are skipped.
    Space recovery may be delayed by shared layers or runtime leases.
@z

@x
    Local-only: cloud template pruning is not supported.
@y
    Local-only: cloud template pruning is not supported.
@z

@x
usage: sbx template prune [flags]
@y
usage: sbx template prune [flags]
@z

% options:

@x all
      usage: Also remove unused tagged images, including saved templates
@y
      usage: Also remove unused tagged images, including saved templates
@z

@x dry-run
      usage: List the images that would be removed without removing them
@y
      usage: List the images that would be removed without removing them
@z

@x filter
      usage: |
        Filter candidates (supported: until=TIMESTAMP — created before TIMESTAMP)
@y
      usage: |
        Filter candidates (supported: until=TIMESTAMP — created before TIMESTAMP)
@z

@x force
      usage: Skip confirmation prompts
@y
      usage: Skip confirmation prompts
@z

@x format
      usage: 'Output format: table, json or yaml'
@y
      usage: 'Output format: table, json or yaml'
@z

@x help
      usage: help for prune
@y
      usage: help for prune
@z

@x json
      usage: Output in JSON format
@y
      usage: Output in JSON format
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
      # Preview unused digest-only and untagged images
      sbx template prune --dry-run
@y
example: |4-
      # Preview unused digest-only and untagged images
      sbx template prune --dry-run
@z

@x
      # Remove all unused images older than a week
      sbx template prune --all --filter until=168h
@y
      # Remove all unused images older than a week
      sbx template prune --all --filter until=168h
@z

@x
      # Remove unused images without confirmation
      sbx template prune --all --force
@y
      # Remove unused images without confirmation
      sbx template prune --all --force
@z

@x
      # Output the preview as JSON
      sbx template prune --all --dry-run --format json
@y
      # Output the preview as JSON
      sbx template prune --all --dry-run --format json
@z

% see_also:

@x
    - sbx template - Manage sandbox templates
@y
    - sbx template - Manage sandbox templates
@z
