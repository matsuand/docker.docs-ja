%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
command: docker pass set
short: Set a secret
long: |-
    Stores a secret in the local OS keychain. Three ways to pass the value:
      - `docker pass set NAME` prompts for it when standard input is a terminal.
        Typed or pasted input is masked.
      - `... | docker pass set NAME` or `docker pass set NAME < file` reads it
        from standard input. Use this for scripts and for multi-line or binary
        values.
      - `docker pass set NAME=VALUE` sets it inline. Avoid this in an interactive
        shell as the value ends up in your shell history.
@y
command: docker pass set
short: Set a secret
long: |-
    Stores a secret in the local OS keychain. Three ways to pass the value:
      - `docker pass set NAME` prompts for it when standard input is a terminal.
        Typed or pasted input is masked.
      - `... | docker pass set NAME` or `docker pass set NAME < file` reads it
        from standard input. Use this for scripts and for multi-line or binary
        values.
      - `docker pass set NAME=VALUE` sets it inline. Avoid this in an interactive
        shell as the value ends up in your shell history.
@z

@x
    Pass `--force` to overwrite an existing secret. Without it, macOS (Keychain)
    refuses with a duplicate-item error, while Linux (Secret Service) and Windows
    (Credential Manager) overwrite silently. The replacement is atomic except on
    macOS, where the Keychain API deletes the old item before adding the new one.
@y
    Pass `--force` to overwrite an existing secret. Without it, macOS (Keychain)
    refuses with a duplicate-item error, while Linux (Secret Service) and Windows
    (Credential Manager) overwrite silently. The replacement is atomic except on
    macOS, where the Keychain API deletes the old item before adding the new one.
@z

@x
usage: docker pass set id[=value] [flags]
@y
usage: docker pass set id[=value] [flags]
@z

% options:

@x force
      description: Overwrite existing secret if it already exists
@y
      description: Overwrite existing secret if it already exists
@z

@x metadata
      description: Non-sensitive key=value metadata (repeatable)
@y
      description: Non-sensitive key=value metadata (repeatable)
@z

@x
examples: |-
    ### Type or paste the value at the prompt:
@y
examples: |-
    ### Type or paste the value at the prompt:
@z

% snip command...

@x
    ### Pipe the value from another command:
@y
    ### Pipe the value from another command:
@z

% snip command...

@x
    ### Read a multi-line value from a file:
@y
    ### Read a multi-line value from a file:
@z

% snip command...

@x
    ### Pass the value inline:
@y
    ### Pass the value inline:
@z

% snip command...

@x
    ### Attach metadata:
@y
    ### Attach metadata:
@z

% snip command...

@x
    ### Pipe value and metadata as JSON:
@y
    ### Pipe value and metadata as JSON:
@z

% snip command...

@x
    ### Overwrite an existing secret:
@y
    ### Overwrite an existing secret:
@z

% snip command...
