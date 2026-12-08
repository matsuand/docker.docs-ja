%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
command: docker pass get
short: Get a secret from a keystore.
long: |-
    Retrieves a named secret from the local OS keychain and prints its ID. The
    secret value is masked.

    `--reveal` shows the secret value in plaintext.
@y
command: docker pass get
short: Get a secret from a keystore.
long: |-
    Retrieves a named secret from the local OS keychain and prints its ID. The
    secret value is masked.

    `--reveal` shows the secret value in plaintext.
@z

@x
usage: docker pass get NAME [flags]
@y
usage: docker pass get NAME [flags]
@z

% options:

@x reveal
      description: Show the secret value in plaintext
@y
      description: Show the secret value in plaintext
@z

@x
examples: |-
    ### Show a secret with its value masked:
@y
examples: |-
    ### Show a secret with its value masked:
@z

% snip command...

@x
    ### Show the secret value in plaintext:
@y
    ### Show the secret value in plaintext:
@z

% snip command...
