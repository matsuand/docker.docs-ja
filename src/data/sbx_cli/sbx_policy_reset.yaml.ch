%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
name: sbx policy reset
synopsis: Reset policies to defaults
description: |-
    Remove all custom policies and restart the daemon to restore defaults.
@y
name: sbx policy reset
synopsis: Reset policies to defaults
description: |-
    Remove all custom policies and restart the daemon to restore defaults.
@z

@x
    This deletes the local policy store and restarts the daemon immediately. You
    are then prompted to choose the global network policy; without an interactive
    terminal, initialize it after the reset by choosing a preset as shown below.
@y
    This deletes the local policy store and restarts the daemon immediately. You
    are then prompted to choose the global network policy; without an interactive
    terminal, initialize it after the reset by choosing a preset as shown below.
@z

@x
    If sandboxes are currently running, they will be stopped when the daemon
    shuts down. You will be prompted for confirmation unless --force is used.
@y
    If sandboxes are currently running, they will be stopped when the daemon
    shuts down. You will be prompted for confirmation unless --force is used.
@z

@x
    With --cloud:
    Remove the custom cloud network policy for your account without restarting
    the local daemon. Confirm the reset or pass --force. The command then shows
    the cloud default policy.
@y
    With --cloud:
    Remove the custom cloud network policy for your account without restarting
    the local daemon. Confirm the reset or pass --force. The command then shows
    the cloud default policy.
@z

@x
    If your account's network policy is in Docker governance, reset sets that
    policy to allow every host instead.
@y
    If your account's network policy is in Docker governance, reset sets that
    policy to allow every host instead.
@z

@x
usage: sbx policy reset [flags]
@y
usage: sbx policy reset [flags]
@z

% options:

@x force
      usage: Skip confirmation prompt
@y
      usage: Skip confirmation prompt
@z

@x help
      usage: help for reset
@y
      usage: reset に関するヘルプを表示します。
@z

% inherited_options:

@x debug
      usage: Enable debug logging
@y
      usage: デバッグログを有効にします。
@z

@x
example: |4-
      # Reset policies — prompts if sandboxes are running
      sbx policy reset
@y
example: |4-
      # Reset policies — prompts if sandboxes are running
      sbx policy reset
@z

@x
      # Reset policies without confirmation
      sbx policy reset --force
@y
      # Reset policies without confirmation
      sbx policy reset --force
@z

@x
      # Reset and initialize in a script; use balanced, allow-all, or deny-all
      sbx --no-input policy reset --force && sbx policy init balanced
@y
      # Reset and initialize in a script; use balanced, allow-all, or deny-all
      sbx --no-input policy reset --force && sbx policy init balanced
@z

@x
      sbx --cloud policy reset
      sbx --cloud policy reset --force
@y
      sbx --cloud policy reset
      sbx --cloud policy reset --force
@z

% see_also:

@x
    - sbx policy - Manage sandbox policies
@y
    - sbx policy - Manage sandbox policies
@z
