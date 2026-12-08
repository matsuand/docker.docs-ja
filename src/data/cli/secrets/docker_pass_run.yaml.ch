%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
command: docker pass run
short: Run a command with `se://` environment references resolved.
long: |-
    Scans the current environment (plus any `--env-file` and `--env` inputs) for
    variables whose value is exactly `se://<ID|pattern>`. Each reference is resolved
    through the secrets-engine daemon and the resolved value is passed to the child
    process. When several secrets match, the first match is used.
    `--env` overrides `--env-file`; both override the process environment.
    The child inherits stdin, stdout, and stderr.
@y
command: docker pass run
short: Run a command with `se://` environment references resolved.
long: |-
    Scans the current environment (plus any `--env-file` and `--env` inputs) for
    variables whose value is exactly `se://<ID|pattern>`. Each reference is resolved
    through the secrets-engine daemon and the resolved value is passed to the child
    process. When several secrets match, the first match is used.
    `--env` overrides `--env-file`; both override the process environment.
    The child inherits stdin, stdout, and stderr.
@z

@x
    Requires the secrets-engine daemon (Docker Desktop) to be running.
@y
    Requires the secrets-engine daemon (Docker Desktop) to be running.
@z

@x
    If any reference cannot be resolved, the command fails before the child is
    started and exits non-zero.
@y
    If any reference cannot be resolved, the command fails before the child is
    started and exits non-zero.
@z

@x
usage: docker pass run -- CMD [ARGS...] [flags]
@y
usage: docker pass run -- CMD [ARGS...] [flags]
@z

% options:

@x env
      description: Set an environment variable as `KEY=VALUE`; the value may be an se:// reference. Repeatable; overrides --env-file and the process environment.
@y
      description: Set an environment variable as `KEY=VALUE`; the value may be an se:// reference. Repeatable; overrides --env-file and the process environment.
@z

@x env-file
      description: Read environment variables from a dotenv-formatted file. Repeatable; later files override earlier files and the process environment.
@y
      description: Read environment variables from a dotenv-formatted file. Repeatable; later files override earlier files and the process environment.
@z

@x
examples: |-
    ### Run a command with one secret in its environment:
@y
examples: |-
    ### Run a command with one secret in its environment:
@z

% snip command...

@x
    ### Pass several secrets to a shell script, which reads them like any other variable:
@y
    ### Pass several secrets to a shell script, which reads them like any other variable:
@z

% snip command...

@x
    ### Resolve references from a dotenv file:
@y
    ### Resolve references from a dotenv file:
@z

% snip command...

@x
    ### Inline shell (single quotes leave `$DB_PASSWORD` for the child shell to expand):
@y
    ### Inline shell (single quotes leave `$DB_PASSWORD` for the child shell to expand):
@z

% snip command...

@x
    ### Wildcard pattern (the first matching secret is used):
@y
    ### Wildcard pattern (the first matching secret is used):
@z

% snip command...

@x
    ### References already in the calling environment are resolved too:
@y
    ### References already in the calling environment are resolved too:
@z

% snip command...

@x
    ### Combine sources (`--env` overrides `--env-file`; later files override earlier ones; all override the process environment):
@y
    ### Combine sources (`--env` overrides `--env-file`; later files override earlier ones; all override the process environment):
@z

% snip command...
