%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
name: sbx skills update
synopsis: Update skills added from repositories
experimental: true
description: |-
    Download the latest versions of skills installed with 'sbx skills add'.
    An updated skill is replaced completely, including any local changes to it.
@y
name: sbx skills update
synopsis: Update skills added from repositories
experimental: true
description: |-
    Download the latest versions of skills installed with 'sbx skills add'.
    An updated skill is replaced completely, including any local changes to it.
@z

@x
    With no names, every skill added from a repository is updated. Specify one or
    more names to update only those skills. Skills installed with 'sbx skills
    import' must be added from a repository before they can be updated.
@y
    With no names, every skill added from a repository is updated. Specify one or
    more names to update only those skills. Skills installed with 'sbx skills
    import' must be added from a repository before they can be updated.
@z

@x
usage: sbx skills update [SKILL...] [flags]
@y
usage: sbx skills update [SKILL...] [flags]
@z

% options:

@x help
      usage: help for update
@y
      usage: update に関するヘルプを表示します。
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
      # Update every skill added from a repository
      sbx skills update
@y
example: |4-
      # Update every skill added from a repository
      sbx skills update
@z

@x
      # Update one skill
      sbx skills update my-skill
@y
      # Update one skill
      sbx skills update my-skill
@z

% see_also:

@x
    - sbx skills - (Experimental) Manage skills available in sandboxes
@y
    - sbx skills - (Experimental) Manage skills available in sandboxes
@z
