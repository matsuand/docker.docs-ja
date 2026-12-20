%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Docker Sandboxes settings
linkTitle: Settings
description: Configure Docker Sandboxes with sbx settings. View effective values, manage persistent overrides, and use environment variables for supported settings.
keywords: docker sandboxes, sbx, settings, configuration, environment variables, overrides
@y
title: Docker Sandboxes settings
linkTitle: Settings
description: Configure Docker Sandboxes with sbx settings. View effective values, manage persistent overrides, and use environment variables for supported settings.
keywords: docker sandboxes, sbx, settings, configuration, environment variables, overrides
@z

@x
Use `sbx settings` to configure Docker Sandboxes on your host, including
clipboard access, kit sources, and defaults for sandbox creation. Settings
apply across your local sandboxes. For project-specific configuration, use
[environment files](environment-files.md).
@y
Use `sbx settings` to configure Docker Sandboxes on your host, including
clipboard access, kit sources, and defaults for sandbox creation. Settings
apply across your local sandboxes. For project-specific configuration, use
[environment files](environment-files.md).
@z

@x
The commands read and write settings through the local daemon, starting it if
necessary. Overrides persist across CLI invocations and daemon restarts.
@y
The commands read and write settings through the local daemon, starting it if
necessary. Overrides persist across CLI invocations and daemon restarts.
@z

@x
## View settings
@y
## View settings
@z

@x
List settings with their effective value, type, source, and description:
@y
List settings with their effective value, type, source, and description:
@z

@x
```console
$ sbx settings ls
```
@y
```console
$ sbx settings ls
```
@z

@x
Long values and descriptions are truncated in the table. Use
`sbx settings ls --no-trunc` for complete text, or `sbx settings ls --json`
for JSON output. The JSON records also include defaults and environment
variable names where available.
@y
Long values and descriptions are truncated in the table. Use
`sbx settings ls --no-trunc` for complete text, or `sbx settings ls --json`
for JSON output. The JSON records also include defaults and environment
variable names where available.
@z

@x
To inspect one setting:
@y
To inspect one setting:
@z

@x
```console
$ sbx settings get clipboard.imagePaste
false
$ sbx settings get clipboard.imagePaste --json
```
@y
```console
$ sbx settings get clipboard.imagePaste
false
$ sbx settings get clipboard.imagePaste --json
```
@z

@x
By default, `get` prints only the effective value. Use `--json` or
`--format yaml` for the complete setting record, including the source and default.
@y
By default, `get` prints only the effective value. Use `--json` or
`--format yaml` for the complete setting record, including the source and default.
@z

@x
## Change a setting
@y
## Change a setting
@z

@x
Set an override by passing the setting key and a value of the required type.
For example, allow sandboxed agents to read images from your host clipboard:
@y
Set an override by passing the setting key and a value of the required type.
For example, allow sandboxed agents to read images from your host clipboard:
@z

@x
```console
$ sbx settings set clipboard.imagePaste true
```
@y
```console
$ sbx settings set clipboard.imagePaste true
```
@z

@x
For JSON values, quote the argument so your shell passes it intact. This
example permits kits from Docker Hub and your organization's GitHub repositories:
@y
For JSON values, quote the argument so your shell passes it intact. This
example permits kits from Docker Hub and your organization's GitHub repositories:
@z

@x
```console
$ sbx settings set kit.allowedSources '["docker.io/","github.com/myorg/"]'
```
@y
```console
$ sbx settings set kit.allowedSources '["docker.io/","github.com/myorg/"]'
```
@z

@x
JSON arrays and objects replace the whole value. Include any entries you want
to keep.
@y
JSON arrays and objects replace the whole value. Include any entries you want
to keep.
@z

@x
Remove an override with `unset`:
@y
Remove an override with `unset`:
@z

@x
```console
$ sbx settings unset clipboard.imagePaste
```
@y
```console
$ sbx settings unset clipboard.imagePaste
```
@z

@x
The setting falls back to its environment variable, if set, or its default.
Setting a value equal to its built-in default also removes the stored override.
@y
The setting falls back to its environment variable, if set, or its default.
Setting a value equal to its built-in default also removes the stored override.
@z

@x
### Value precedence
@y
### Value precedence
@z

@x
For each setting, the first available value wins:
@y
For each setting, the first available value wins:
@z

@x
1. The setting's environment variable, if it has one
2. A user override written with `sbx settings set`
3. The built-in default
@y
1. The setting's environment variable, if it has one
2. A user override written with `sbx settings set`
3. The built-in default
@z

@x
The `SOURCE` column in `sbx settings ls` identifies the selected source as
`envvar`, `override`, or `default`. If an environment variable takes precedence,
`set` still updates the stored override and reports why the effective value
hasn't changed. `unset` removes only the stored override, not the environment
variable.
@y
The `SOURCE` column in `sbx settings ls` identifies the selected source as
`envvar`, `override`, or `default`. If an environment variable takes precedence,
`set` still updates the stored override and reports why the effective value
hasn't changed. `unset` removes only the stored override, not the environment
variable.
@z

@x
### When changes take effect
@y
### When changes take effect
@z

@x
Most changes take effect within about five seconds. Settings marked `yes` in
the `RESTART` column require a daemon restart for existing daemon-side consumers:
@y
Most changes take effect within about five seconds. Settings marked `yes` in
the `RESTART` column require a daemon restart for existing daemon-side consumers:
@z

@x
```console
$ sbx daemon restart
```
@y
```console
$ sbx daemon restart
```
@z

@x
The `set` and `unset` commands print a restart reminder when needed. Some
settings apply only when creating a sandbox: changing a template default or disk
size doesn't update existing sandboxes. Proxy settings have separate timing for
CLI requests, daemon traffic, and sandbox traffic. See
[When proxy changes take effect](upstream-proxy.md#when-changes-take-effect).
@y
The `set` and `unset` commands print a restart reminder when needed. Some
settings apply only when creating a sandbox: changing a template default or disk
size doesn't update existing sandboxes. Proxy settings have separate timing for
CLI requests, daemon traffic, and sandbox traffic. See
[When proxy changes take effect](upstream-proxy.md#when-changes-take-effect).
@z

@x
## Environment variables
@y
## Environment variables
@z

@x
Some settings have an environment variable equivalent, listed in the reference
entries below. These variables configure Docker Sandboxes on the host. They
don't set environment variables inside a sandbox.
@y
Some settings have an environment variable equivalent, listed in the reference
entries below. These variables configure Docker Sandboxes on the host. They
don't set environment variables inside a sandbox.
@z

@x
The daemon inherits environment variables when it starts. Export a variable
before the first `sbx` command, or restart an existing daemon from the shell
where you set it. For example:
@y
The daemon inherits environment variables when it starts. Export a variable
before the first `sbx` command, or restart an existing daemon from the shell
where you set it. For example:
@z

@x
```console
$ export DOCKER_SANDBOXES_TLS_ALLOW_NEGATIVE_SERIAL=true
$ sbx daemon restart
$ sbx settings get tls.allowNegativeSerial
true
```
@y
```console
$ export DOCKER_SANDBOXES_TLS_ALLOW_NEGATIVE_SERIAL=true
$ sbx daemon restart
$ sbx settings get tls.allowNegativeSerial
true
```
@z

@x
Changing your shell environment doesn't change the environment of a running
daemon, even for settings that normally take effect without a restart. To
return to a stored override or default, remove the variable and restart:
@y
Changing your shell environment doesn't change the environment of a running
daemon, even for settings that normally take effect without a restart. To
return to a stored override or default, remove the variable and restart:
@z

@x
```console
$ unset DOCKER_SANDBOXES_TLS_ALLOW_NEGATIVE_SERIAL
$ sbx daemon restart
```
@y
```console
$ unset DOCKER_SANDBOXES_TLS_ALLOW_NEGATIVE_SERIAL
$ sbx daemon restart
```
@z

@x
CLI operations that read settings locally use their own environment on each
invocation. Keep the CLI and daemon environments consistent when using these
variables. A persistent override with `sbx settings set` avoids needing to
export a variable in each shell.
@y
CLI operations that read settings locally use their own environment on each
invocation. Keep the CLI and daemon environments consistent when using these
variables. A persistent override with `sbx settings set` avoids needing to
export a variable in each shell.
@z

@x
### Migrate retired environment overrides
@y
### Migrate retired environment overrides
@z

@x
Docker Sandboxes v0.55 ignores the environment overrides in the following table.
Before upgrading, save any values you need with `sbx settings set`. For example,
in a Bash or Zsh shell where the variable is still set:
@y
Docker Sandboxes v0.55 ignores the environment overrides in the following table.
Before upgrading, save any values you need with `sbx settings set`. For example,
in a Bash or Zsh shell where the variable is still set:
@z

@x
```console
$ sbx settings set clipboard.imagePaste "$DOCKER_SANDBOXES_CLIPBOARD_IMAGE_PASTE"
```
@y
```console
$ sbx settings set clipboard.imagePaste "$DOCKER_SANDBOXES_CLIPBOARD_IMAGE_PASTE"
```
@z

@x
Quote the value to preserve JSON arrays and objects as one argument. Remove the
retired exports from your shell startup files or service configuration after
saving their values.
@y
Quote the value to preserve JSON arrays and objects as one argument. Remove the
retired exports from your shell startup files or service configuration after
saving their values.
@z

@x
| Retired environment variable | Setting key |
| --- | --- |
| `DOCKER_SANDBOXES_CLIPBOARD_IMAGE_PASTE` | `clipboard.imagePaste` |
| `DOCKER_SANDBOXES_KIT_ALLOWED_SOURCES` | `kit.allowedSources` |
| `DOCKER_SANDBOXES_KIT_ALLOW_LOCAL` | `kit.allowLocalKits` |
| `DOCKER_SANDBOXES_KIT_IGNORE_TLOG` | `kit.ignoreTransparencyLog` |
| `DOCKER_SANDBOXES_KIT_REQUIRE_SIGNATURE` | `kit.requireSignature` |
| `DOCKER_SANDBOXES_KIT_TRUSTED_SIGNERS` | `kit.trustedSigners` |
| `DOCKER_SANDBOXES_MODEL_PROVIDERS` | `model.providers` |
| `DOCKER_SANDBOXES_SSH_AUTO_CREATE` | `ssh.autoCreate` |
| `DOCKER_SANDBOXES_SSH_DEFAULT_AGENT` | `ssh.defaultAgent` |
| `DOCKER_SANDBOXES_SSH_DEFAULT_TEMPLATE` | `ssh.defaultTemplate` |
| `DOCKER_SANDBOXES_SSH_WORKSPACE_ROOT` | `ssh.workspaceRoot` |
{aria-label="Retired environment variables and replacement setting keys"}
@y
| Retired environment variable | Setting key |
| --- | --- |
| `DOCKER_SANDBOXES_CLIPBOARD_IMAGE_PASTE` | `clipboard.imagePaste` |
| `DOCKER_SANDBOXES_KIT_ALLOWED_SOURCES` | `kit.allowedSources` |
| `DOCKER_SANDBOXES_KIT_ALLOW_LOCAL` | `kit.allowLocalKits` |
| `DOCKER_SANDBOXES_KIT_IGNORE_TLOG` | `kit.ignoreTransparencyLog` |
| `DOCKER_SANDBOXES_KIT_REQUIRE_SIGNATURE` | `kit.requireSignature` |
| `DOCKER_SANDBOXES_KIT_TRUSTED_SIGNERS` | `kit.trustedSigners` |
| `DOCKER_SANDBOXES_MODEL_PROVIDERS` | `model.providers` |
| `DOCKER_SANDBOXES_SSH_AUTO_CREATE` | `ssh.autoCreate` |
| `DOCKER_SANDBOXES_SSH_DEFAULT_AGENT` | `ssh.defaultAgent` |
| `DOCKER_SANDBOXES_SSH_DEFAULT_TEMPLATE` | `ssh.defaultTemplate` |
| `DOCKER_SANDBOXES_SSH_WORKSPACE_ROOT` | `ssh.workspaceRoot` |
{aria-label="Retired environment variables and replacement setting keys"}
@z

@x
Preserve any kit source restrictions, trusted signers, and signature
requirements before upgrading. Without saved settings or administrator policy,
local kits are allowed and signatures are optional. Administrator constraints
remain in effect.
@y
Preserve any kit source restrictions, trusted signers, and signature
requirements before upgrading. Without saved settings or administrator policy,
local kits are allowed and signatures are optional. Administrator constraints
remain in effect.
@z

@x
Restart the daemon after changing SSH settings with `sbx daemon restart`.
Other supported environment bindings are unchanged.
@y
Restart the daemon after changing SSH settings with `sbx daemon restart`.
Other supported environment bindings are unchanged.
@z

@x
## Settings reference
@y
## Settings reference
@z

@x
Each entry lists its built-in default, before overrides. An environment
variable appears only when the setting has a direct equivalent. Use
`sbx settings ls` to inspect the values supported by your installed version.
@y
Each entry lists its built-in default, before overrides. An environment
variable appears only when the setting has a direct equivalent. Use
`sbx settings ls` to inspect the values supported by your installed version.
@z

@x
### Agents and host access
@y
### Agents and host access
@z

@x
#### browser.enabled {.wrap-anywhere}
@y
#### browser.enabled {.wrap-anywhere}
@z

@x
{{< setting-metadata type="boolean" default="true" >}}
@y
{{< setting-metadata type="boolean" default="true" >}}
@z

@x
Set this to `false` to prevent sandboxed processes from opening URLs in your
host browser:
@y
Set this to `false` to prevent sandboxed processes from opening URLs in your
host browser:
@z

@x
```console
$ sbx settings set browser.enabled false
```
@y
```console
$ sbx settings set browser.enabled false
```
@z

@x
This also prevents in-sandbox OAuth logins that redirect to localhost.
@y
This also prevents in-sandbox OAuth logins that redirect to localhost.
@z

@x
#### clipboard.imagePaste {.wrap-anywhere}
@y
#### clipboard.imagePaste {.wrap-anywhere}
@z

@x
{{< setting-metadata type="boolean" default="false" >}}
@y
{{< setting-metadata type="boolean" default="false" >}}
@z

@x
Turn this on to paste screenshots and other host clipboard images into agents
such as Claude Code and Codex with `Ctrl+V`. Text paste doesn't need this setting.
@y
Turn this on to paste screenshots and other host clipboard images into agents
such as Claude Code and Codex with `Ctrl+V`. Text paste doesn't need this setting.
@z

@x
```console
$ sbx settings set clipboard.imagePaste true
```
@y
```console
$ sbx settings set clipboard.imagePaste true
```
@z

@x
When a sandboxed process requests a paste, the host proxy reads the clipboard
image and returns it as `image/png`. Images larger than 64 MiB appear as an
empty clipboard. The proxy never caches or logs clipboard contents.
@y
When a sandboxed process requests a paste, the host proxy reads the clipboard
image and returns it as `image/png`. Images larger than 64 MiB appear as an
empty clipboard. The proxy never caches or logs clipboard contents.
@z

@x
Changes apply to running sandboxes within a few seconds. Set the value to
`false` to turn image paste off.
@y
Changes apply to running sandboxes within a few seconds. Set the value to
`false` to turn image paste off.
@z

@x
#### clipboard.textCopy {.wrap-anywhere}
@y
#### clipboard.textCopy {.wrap-anywhere}
@z

@x
{{< setting-metadata type="boolean" default="false" >}}
@y
{{< setting-metadata type="boolean" default="false" >}}
@z

@x
Turn this on from your host to let processes in local sandboxes copy text to
your host clipboard.
@y
Turn this on from your host to let processes in local sandboxes copy text to
your host clipboard.
@z

@x
```console
$ sbx settings set clipboard.textCopy true
```
@y
```console
$ sbx settings set clipboard.textCopy true
```
@z

@x
Run this example from your host with a sandbox that includes the `xclip`
command Docker Sandboxes provides. On Linux, the host also needs a graphical
session and a clipboard tool such as `wl-copy` for Wayland or `xclip` for X11.
@y
Run this example from your host with a sandbox that includes the `xclip`
command Docker Sandboxes provides. On Linux, the host also needs a graphical
session and a clipboard tool such as `wl-copy` for Wayland or `xclip` for X11.
@z

@x
```console
$ sbx exec --tty my-sandbox sh -c 'printf "%s" "Hello from sandbox" | xclip -selection clipboard'
```
@y
```console
$ sbx exec --tty my-sandbox sh -c 'printf "%s" "Hello from sandbox" | xclip -selection clipboard'
```
@z

@x
Paste into a host application to verify that the command copied the text.
Changes apply to running sandboxes within a few seconds. Set the value to
`false` to block further writes. See
[host clipboard isolation](/manuals/sandboxes/security/isolation.md#host-clipboard) for how
this setting relates to copying and pasting in your terminal.
@y
Paste into a host application to verify that the command copied the text.
Changes apply to running sandboxes within a few seconds. Set the value to
`false` to block further writes. See
[host clipboard isolation](/manuals/sandboxes/security/isolation.md#host-clipboard) for how
this setting relates to copying and pasting in your terminal.
@z

@x
#### claude.chrome {.wrap-anywhere}
@y
#### claude.chrome {.wrap-anywhere}
@z

@x
{{< setting-metadata type="boolean" default="false" >}}
@y
{{< setting-metadata type="boolean" default="false" >}}
@z

@x
Turn this on to let sandboxed Claude Code access host browser tabs through
Claude in Chrome:
@y
Turn this on to let sandboxed Claude Code access host browser tabs through
Claude in Chrome:
@z

@x
```console
$ sbx settings set claude.chrome true
```
@y
```console
$ sbx settings set claude.chrome true
```
@z

@x
Changes apply to new browser connections from running sandboxes. Set it to
`false` to block further connections; established connections stay active until
you end the Claude browser sessions. See
[Claude in Chrome](../agents/claude-code.md#claude-in-chrome) for authentication
requirements and setup.
@y
Changes apply to new browser connections from running sandboxes. Set it to
`false` to block further connections; established connections stay active until
you end the Claude browser sessions. See
[Claude in Chrome](../agents/claude-code.md#claude-in-chrome) for authentication
requirements and setup.
@z

@x
#### claude.remoteControl {.wrap-anywhere}
@y
#### claude.remoteControl {.wrap-anywhere}
@z

@x
{{< setting-metadata type="boolean" default="false" >}}
@y
{{< setting-metadata type="boolean" default="false" >}}
@z

@x
Turn this on before using Claude Code's `/remote-control` command inside a
sandbox:
@y
Turn this on before using Claude Code's `/remote-control` command inside a
sandbox:
@z

@x
```console
$ sbx settings set claude.remoteControl true
```
@y
```console
$ sbx settings set claude.remoteControl true
```
@z

@x
Docker Sandboxes keeps Remote Control environment and session credentials on
the host. The sandbox receives placeholders, and the proxy supplies the real
credentials only for the environment or session they belong to while this
setting is enabled. Remotely supplied environment variables and MCP
configuration aren't passed into the sandbox.
@y
Docker Sandboxes keeps Remote Control environment and session credentials on
the host. The sandbox receives placeholders, and the proxy supplies the real
credentials only for the environment or session they belong to while this
setting is enabled. Remotely supplied environment variables and MCP
configuration aren't passed into the sandbox.
@z

@x
Set this to `false` to stop the proxy from supplying Remote Control credentials.
Changes apply to requests from running sandboxes. See
[Claude Code remote control](../agents/claude-code.md#remote-control).
@y
Set this to `false` to stop the proxy from supplying Remote Control credentials.
Changes apply to requests from running sandboxes. See
[Claude Code remote control](../agents/claude-code.md#remote-control).
@z

@x
#### env.rememberHostCommands {.wrap-anywhere}
@y
#### env.rememberHostCommands {.wrap-anywhere}
@z

@x
{{< setting-metadata type="boolean" default="false" >}}
@y
{{< setting-metadata type="boolean" default="false" >}}
@z

@x
Use this when you repeatedly run a trusted environment file and want to
approve its host commands once, until those commands change:
@y
Use this when you repeatedly run a trusted environment file and want to
approve its host commands once, until those commands change:
@z

@x
```console
$ sbx settings set env.rememberHostCommands true
```
@y
```console
$ sbx settings set env.rememberHostCommands true
```
@z

@x
The first approval is still required. Commands run on your host with your
permissions, outside the sandbox. Leave the setting at `false` to require
approval on every invocation, or use `--force` to approve only one
invocation. See [environment lifecycle commands](environment-files.md#lifecycle).
@y
The first approval is still required. Commands run on your host with your
permissions, outside the sandbox. Leave the setting at `false` to require
approval on every invocation, or use `--force` to approve only one
invocation. See [environment lifecycle commands](environment-files.md#lifecycle).
@z

@x
#### mounts.allowSensitiveState {.wrap-anywhere}
@y
#### mounts.allowSensitiveState {.wrap-anywhere}
@z

@x
{{< setting-metadata type="boolean" default="false" >}}
@y
{{< setting-metadata type="boolean" default="false" >}}
@z

@x
Local sandboxes reject host mounts whose resolved paths overlap Docker Sandboxes
configuration, state, or filesystem credential directories. This includes
read-only mounts and broad workspaces, such as a home directory that contains
protected directories.
@y
Local sandboxes reject host mounts whose resolved paths overlap Docker Sandboxes
configuration, state, or filesystem credential directories. This includes
read-only mounts and broad workspaces, such as a home directory that contains
protected directories.
@z

@x
Protected paths include the directory that contains `credentials.yaml`, where
`sbx` stores [credential bindings](credentials.md#credential-bindings).
On macOS and Linux, this directory is `~/.config/sbx`, or
`$XDG_CONFIG_HOME/sbx` if you set `XDG_CONFIG_HOME`. On Windows, it's
`%APPDATA%\sbx`.
@y
Protected paths include the directory that contains `credentials.yaml`, where
`sbx` stores [credential bindings](credentials.md#credential-bindings).
On macOS and Linux, this directory is `~/.config/sbx`, or
`$XDG_CONFIG_HOME/sbx` if you set `XDG_CONFIG_HOME`. On Windows, it's
`%APPDATA%\sbx`.
@z

@x
For example, `sbx` rejects a mount of `~/.config` if it contains the protected
`sbx` directory. Mount only the subdirectory you need, such as `~/.config/nvim`.
@y
For example, `sbx` rejects a mount of `~/.config` if it contains the protected
`sbx` directory. Mount only the subdirectory you need, such as `~/.config/nvim`.
@z

@x
If you intend to grant access to a protected directory, enable the setting
before creating the sandbox, adding the mount, or introducing a protected
mount through a kit change:
@y
If you intend to grant access to a protected directory, enable the setting
before creating the sandbox, adding the mount, or introducing a protected
mount through a kit change:
@z

@x
```console
$ sbx settings set mounts.allowSensitiveState true
```
@y
```console
$ sbx settings set mounts.allowSensitiveState true
```
@z

@x
[Organization filesystem policy](../../ai-governance/organization/policies/filesystem.md)
still applies and can block a mount even when this setting is enabled.
Enabling this setting can expose sensitive host data to sandboxed processes.
@y
[Organization filesystem policy](../../ai-governance/organization/policies/filesystem.md)
still applies and can block a mount even when this setting is enabled.
Enabling this setting can expose sensitive host data to sandboxed processes.
@z

@x
Set it to `false` to block further mounts that overlap protected directories:
@y
Set it to `false` to block further mounts that overlap protected directories:
@z

@x
```console
$ sbx settings set mounts.allowSensitiveState false
```
@y
```console
$ sbx settings set mounts.allowSensitiveState false
```
@z

@x
Disabling the setting doesn't revoke access through mounts already admitted.
Remove those mounts or remove the sandbox to withdraw that access. Creating or
recreating a sandbox with protected mounts requires the setting to be enabled
again.
@y
Disabling the setting doesn't revoke access through mounts already admitted.
Remove those mounts or remove the sandbox to withdraw that access. Creating or
recreating a sandbox with protected mounts requires the setting to be enabled
again.
@z

@x
#### sandbox.fuse {.wrap-anywhere}
@y
#### sandbox.fuse {.wrap-anywhere}
@z

@x
{{< setting-metadata type="boolean" default="true" >}}
@y
{{< setting-metadata type="boolean" default="true" >}}
@z

@x
Expose `/dev/fuse` and grant the `SYS_ADMIN` capability so processes can mount
FUSE filesystems in local sandboxes. Set this to `false` to disable FUSE access
for sandboxes you create:
@y
Expose `/dev/fuse` and grant the `SYS_ADMIN` capability so processes can mount
FUSE filesystems in local sandboxes. Set this to `false` to disable FUSE access
for sandboxes you create:
@z

@x
```console
$ sbx settings set sandbox.fuse false
```
@y
```console
$ sbx settings set sandbox.fuse false
```
@z

@x
Changes apply only to newly created sandboxes. Existing sandboxes retain their
FUSE configuration, including after restarts. To disable access for one sandbox,
set [`sandboxOptions.fuse`](environment-files.md#sandboxoptions) to `false`
in its environment file. When this setting is `false`, environment files cannot
enable FUSE access. Cloud sandboxes do not support FUSE.
@y
Changes apply only to newly created sandboxes. Existing sandboxes retain their
FUSE configuration, including after restarts. To disable access for one sandbox,
set [`sandboxOptions.fuse`](environment-files.md#sandboxoptions) to `false`
in its environment file. When this setting is `false`, environment files cannot
enable FUSE access. Cloud sandboxes do not support FUSE.
@z

@x
#### ssh.agentForwardingEnabled {.wrap-anywhere}
@y
#### ssh.agentForwardingEnabled {.wrap-anywhere}
@z

@x
{{< setting-metadata type="boolean" default="true" >}}
@y
{{< setting-metadata type="boolean" default="true" >}}
@z

@x
Set this to `false` when sandboxes should not be able to request signatures
from your host SSH agent, including for Git authentication and commit signing:
@y
Set this to `false` when sandboxes should not be able to request signatures
from your host SSH agent, including for Git authentication and commit signing:
@z

@x
```console
$ sbx settings set ssh.agentForwardingEnabled false
$ sbx daemon restart
```
@y
```console
$ sbx settings set ssh.agentForwardingEnabled false
$ sbx daemon restart
```
@z

@x
Restarting the daemon applies the change to existing forwarders. When forwarding
is enabled, the private keys remain on the host, but sandboxed processes can
ask the agent to use them. See [SSH agent credentials](/manuals/sandboxes-cli/workflows/git.md#configure-ssh-agent-forwarding).
@y
Restarting the daemon applies the change to existing forwarders. When forwarding
is enabled, the private keys remain on the host, but sandboxed processes can
ask the agent to use them. See [SSH agent credentials](/manuals/sandboxes-cli/workflows/git.md#configure-ssh-agent-forwarding).
@z

@x
#### ssh.agentSocketPath {.wrap-anywhere}
@y
#### ssh.agentSocketPath {.wrap-anywhere}
@z

@x
{{< setting-metadata type="string" default="Empty string" >}}
@y
{{< setting-metadata type="string" default="Empty string" >}}
@z

@x
Use a fixed path when every sandbox should use the same host SSH agent, such
as a password manager's agent, regardless of which shell starts the sandbox:
@y
Use a fixed path when every sandbox should use the same host SSH agent, such
as a password manager's agent, regardless of which shell starts the sandbox:
@z

@x
```console
$ sbx settings set ssh.agentSocketPath "$SSH_AUTH_SOCK"
$ sbx daemon restart
```
@y
```console
$ sbx settings set ssh.agentSocketPath "$SSH_AUTH_SOCK"
$ sbx daemon restart
```
@z

@x
Run this from a shell whose `SSH_AUTH_SOCK` points to the intended agent. The
command stores that path, not a reference to the variable.
@y
Run this from a shell whose `SSH_AUTH_SOCK` points to the intended agent. The
command stores that path, not a reference to the variable.
@z

@x
When this setting is empty, Docker Sandboxes uses the `SSH_AUTH_SOCK` value
supplied by each client. On Windows, if `SSH_AUTH_SOCK` is also unset, it uses
the `\\.\pipe\openssh-ssh-agent` named pipe. This works with Windows OpenSSH
and with 1Password's SSH agent when it provides that pipe. The host agent must
be running. Set `SSH_AUTH_SOCK` or configure `ssh.agentSocketPath` to use a
different agent.
@y
When this setting is empty, Docker Sandboxes uses the `SSH_AUTH_SOCK` value
supplied by each client. On Windows, if `SSH_AUTH_SOCK` is also unset, it uses
the `\\.\pipe\openssh-ssh-agent` named pipe. This works with Windows OpenSSH
and with 1Password's SSH agent when it provides that pipe. The host agent must
be running. Set `SSH_AUTH_SOCK` or configure `ssh.agentSocketPath` to use a
different agent.
@z

@x
Remove the fixed path with `sbx settings unset ssh.agentSocketPath` and restart
the daemon to update existing forwarders.
@y
Remove the fixed path with `sbx settings unset ssh.agentSocketPath` and restart
the daemon to update existing forwarders.
@z

@x
### Clone-mode Git remote
@y
### Clone-mode Git remote
@z

@x
#### clone.originFromSource {.wrap-anywhere}
@y
#### clone.originFromSource {.wrap-anywhere}
@z

@x
{{< setting-metadata type="boolean" default="false" >}}
@y
{{< setting-metadata type="boolean" default="false" >}}
@z

@x
Set this to `true` on the host to point `origin` in local clone-mode sandboxes
at the read-only host repository at `/run/sandbox/source`:
@y
Set this to `true` on the host to point `origin` in local clone-mode sandboxes
at the read-only host repository at `/run/sandbox/source`:
@z

@x
```console
$ sbx settings set clone.originFromSource true
```
@y
```console
$ sbx settings set clone.originFromSource true
```
@z

@x
By default, the sandbox inherits the host's `origin` URL. This setting changes
only `origin`; other propagated remotes stay unchanged. Inside the sandbox,
`git fetch origin` retrieves committed host changes for you to merge or rebase.
The sandbox can't push to the read-only host repository.
@y
By default, the sandbox inherits the host's `origin` URL. This setting changes
only `origin`; other propagated remotes stay unchanged. Inside the sandbox,
`git fetch origin` retrieves committed host changes for you to merge or rebase.
The sandbox can't push to the read-only host repository.
@z

@x
Changes apply the next time the sandbox starts. Set this to `false` and restart
the sandbox to restore the inherited host `origin` URL. This setting has no
environment variable override.
@y
Changes apply the next time the sandbox starts. Set this to `false` and restart
the sandbox to restore the inherited host `origin` URL. This setting has no
environment variable override.
@z

@x
#### clone.legacyTcpRemote {.wrap-anywhere}
@y
#### clone.legacyTcpRemote {.wrap-anywhere}
@z

@x
{{< setting-metadata type="boolean" default="false" >}}
@y
{{< setting-metadata type="boolean" default="false" >}}
@z

@x
Set this to `true` only for Git clients that ignore the remote's `uploadpack`
setting and cannot use the default daemon socket transport:
@y
Set this to `true` only for Git clients that ignore the remote's `uploadpack`
setting and cannot use the default daemon socket transport:
@z

@x
```console
$ sbx settings set clone.legacyTcpRemote true
```
@y
```console
$ sbx settings set clone.legacyTcpRemote true
```
@z

@x
Changes take effect the next time the sandbox starts. This setting has no
environment variable override and is excluded from `sbx settings ls`. Use
`sbx settings get clone.legacyTcpRemote` to inspect its value.
@y
Changes take effect the next time the sandbox starts. This setting has no
environment variable override and is excluded from `sbx settings ls`. Use
`sbx settings get clone.legacyTcpRemote` to inspect its value.
@z

@x
The TCP compatibility mode exposes the repository and its history through an
unauthenticated localhost Git port that other local accounts on the host can
access. Leave this at `false` to use the daemon socket. See
[Sandbox remote behavior](../workflows/git.md#sandbox-remote-behavior).
@y
The TCP compatibility mode exposes the repository and its history through an
unauthenticated localhost Git port that other local accounts on the host can
access. Leave this at `false` to use the daemon socket. See
[Sandbox remote behavior](../workflows/git.md#sandbox-remote-behavior).
@z

@x
### Images and storage
@y
### Images and storage
@z

@x
#### platform.images.registryMirror {.wrap-anywhere}
@y
#### platform.images.registryMirror {.wrap-anywhere}
@z

@x
{{< setting-metadata type="string" default="Empty string" >}}
@y
{{< setting-metadata type="string" default="Empty string" >}}
@z

@x
Use this when your organization routes Docker Hub pulls through a registry
mirror. Specify a host, optionally with a port and path prefix, without a URL
scheme:
@y
Use this when your organization routes Docker Hub pulls through a registry
mirror. Specify a host, optionally with a port and path prefix, without a URL
scheme:
@z

@x
```console
$ sbx settings set platform.images.registryMirror registry.example.com/docker-remote
```
@y
```console
$ sbx settings set platform.images.registryMirror registry.example.com/docker-remote
```
@z

@x
The mirror applies to template and kit references that resolve to Docker Hub.
References to other registries stay unchanged. An empty value disables
mirroring.
@y
The mirror applies to template and kit references that resolve to Docker Hub.
References to other registries stay unchanged. An empty value disables
mirroring.
@z

@x
A bare, non-loopback host can also configure Docker pulls inside sandboxes
created after the change. A mirror with a path prefix doesn't configure those
pulls. See [registry mirrors](registry-mirror.md) for authentication, certificate
requirements, and how to apply changes to existing sandboxes.
@y
A bare, non-loopback host can also configure Docker pulls inside sandboxes
created after the change. A mirror with a path prefix doesn't configure those
pulls. See [registry mirrors](registry-mirror.md) for authentication, certificate
requirements, and how to apply changes to existing sandboxes.
@z

@x
#### platform.images.useDHI {.wrap-anywhere}
@y
#### platform.images.useDHI {.wrap-anywhere}
@z

@x
{{< setting-metadata type="boolean" default="false" >}}
@y
{{< setting-metadata type="boolean" default="false" >}}
@z

@x
Turn this on to use Docker Hardened Image variants when creating sandboxes
with default agent templates:
@y
Turn this on to use Docker Hardened Image variants when creating sandboxes
with default agent templates:
@z

@x
```console
$ sbx settings set platform.images.useDHI true
```
@y
```console
$ sbx settings set platform.images.useDHI true
```
@z

@x
For example, the default template `docker/sandbox-templates:claude-code-docker`
becomes `dhi/sbx-templates:claude-code-docker`. The image tag stays the same.
An explicit `--template` or a custom kit image takes precedence.
@y
For example, the default template `docker/sandbox-templates:claude-code-docker`
becomes `dhi/sbx-templates:claude-code-docker`. The image tag stays the same.
An explicit `--template` or a custom kit image takes precedence.
@z

@x
Existing sandboxes keep their template. Create a sandbox after changing the
setting to use the selected image variant.
@y
Existing sandboxes keep their template. Create a sandbox after changing the
setting to use the selected image variant.
@z

@x
#### sandbox.disk.dockerVolume {.wrap-anywhere}
@y
#### sandbox.disk.dockerVolume {.wrap-anywhere}
@z

@x
{{< setting-metadata type="string" default="10g" >}}
@y
{{< setting-metadata type="string" default="10g" >}}
@z

@x
Increase this default if sandboxes need more room for Docker images,
containers, and volumes under `/var/lib/docker`. The minimum is 512 MiB:
@y
Increase this default if sandboxes need more room for Docker images,
containers, and volumes under `/var/lib/docker`. The minimum is 512 MiB:
@z

@x
```console
$ sbx settings set sandbox.disk.dockerVolume 20g
```
@y
```console
$ sbx settings set sandbox.disk.dockerVolume 20g
```
@z

@x
The size applies when creating a sandbox. It doesn't resize existing volumes
or increase the size of the sandbox workspace.
@y
The size applies when creating a sandbox. It doesn't resize existing volumes
or increase the size of the sandbox workspace.
@z

@x
To choose a size for one sandbox without changing the default:
@y
To choose a size for one sandbox without changing the default:
@z

@x
```console
$ DOCKER_SANDBOXES_DOCKER_SIZE=30g sbx create claude ~/my-project
```
@y
```console
$ DOCKER_SANDBOXES_DOCKER_SIZE=30g sbx create claude ~/my-project
```
@z

@x
This variable applies to that creation command. It doesn't change the value
reported by `sbx settings get sandbox.disk.dockerVolume`.
@y
This variable applies to that creation command. It doesn't change the value
reported by `sbx settings get sandbox.disk.dockerVolume`.
@z

@x
### Kits
@y
### Kits
@z

@x
#### kit.allowedSources {.wrap-anywhere}
@y
#### kit.allowedSources {.wrap-anywhere}
@z

@x
{{< setting-metadata type="JSON" default="[\"docker.io/\"]" >}}
@y
{{< setting-metadata type="JSON" default="[\"docker.io/\"]" >}}
@z

@x
Add a publisher here before installing its kits from a remote registry or Git
repository. The value replaces the entire allowlist, so retain any sources you
still need:
@y
Add a publisher here before installing its kits from a remote registry or Git
repository. The value replaces the entire allowlist, so retain any sources you
still need:
@z

@x
```console
$ sbx settings set kit.allowedSources '["docker.io/","github.com/myorg/"]'
```
@y
```console
$ sbx settings set kit.allowedSources '["docker.io/","github.com/myorg/"]'
```
@z

@x
Prefixes match on a path-segment boundary: `github.com/myorg/` permits that
organization's repositories, but not `github.com/myorg-other/`. The value
`["*"]` permits any remote source. Local directories and ZIP files are controlled
by [kit.allowLocalKits](#kitallowlocalkits).
@y
Prefixes match on a path-segment boundary: `github.com/myorg/` permits that
organization's repositories, but not `github.com/myorg-other/`. The value
`["*"]` permits any remote source. Local directories and ZIP files are controlled
by [kit.allowLocalKits](#kitallowlocalkits).
@z

@x
See [restrict kit sources](/manuals/sandboxes-cli/use-kits.md#restrict-kit-sources) for source
formats and examples.
@y
See [restrict kit sources](/manuals/sandboxes-cli/use-kits.md#restrict-kit-sources) for source
formats and examples.
@z

@x
#### kit.allowLocalKits {.wrap-anywhere}
@y
#### kit.allowLocalKits {.wrap-anywhere}
@z

@x
{{< setting-metadata type="boolean" default="true" >}}
@y
{{< setting-metadata type="boolean" default="true" >}}
@z

@x
Set this to `false` to require kits to come from a remote source instead of a
local directory or ZIP file:
@y
Set this to `false` to require kits to come from a remote source instead of a
local directory or ZIP file:
@z

@x
```console
$ sbx settings set kit.allowLocalKits false
```
@y
```console
$ sbx settings set kit.allowLocalKits false
```
@z

@x
Remote sources must still satisfy [kit.allowedSources](#kitallowedsources).
Keep this enabled while developing kits locally. Allowing local kits doesn't
exempt them from signature requirements when
[kit.requireSignature](#kitrequiresignature) is enabled.
@y
Remote sources must still satisfy [kit.allowedSources](#kitallowedsources).
Keep this enabled while developing kits locally. Allowing local kits doesn't
exempt them from signature requirements when
[kit.requireSignature](#kitrequiresignature) is enabled.
@z

@x
#### kit.requireSignature {.wrap-anywhere}
@y
#### kit.requireSignature {.wrap-anywhere}
@z

@x
{{< setting-metadata type="boolean" default="false" >}}
@y
{{< setting-metadata type="boolean" default="false" >}}
@z

@x
Turn this on to reject unsigned kits and kits whose signatures don't match
your trusted signers. Configure [kit.trustedSigners](#kittrustedsigners) first,
then require signatures:
@y
Turn this on to reject unsigned kits and kits whose signatures don't match
your trusted signers. Configure [kit.trustedSigners](#kittrustedsigners) first,
then require signatures:
@z

@x
```console
$ sbx settings set kit.requireSignature true
```
@y
```console
$ sbx settings set kit.requireSignature true
```
@z

@x
The check applies when installing kits from local directories, Git, or OCI
registries. ZIP kits can't carry verifiable signatures and are rejected.
@y
The check applies when installing kits from local directories, Git, or OCI
registries. ZIP kits can't carry verifiable signatures and are rejected.
@z

@x
A signature covers the kit's `spec.yaml` and `files/` content. It doesn't pin
image tags or verify downloads performed by the kit's commands. See
[sign and verify kits](/manuals/sandboxes/kits/kits-v2.md#sign-and-verify-kits).
@y
A signature covers the kit's `spec.yaml` and `files/` content. It doesn't pin
image tags or verify downloads performed by the kit's commands. See
[sign and verify kits](/manuals/sandboxes/kits/kits-v2.md#sign-and-verify-kits).
@z

@x
#### kit.trustedSigners {.wrap-anywhere}
@y
#### kit.trustedSigners {.wrap-anywhere}
@z

@x
{{< setting-metadata type="JSON" default="Docker employee identities" >}}
@y
{{< setting-metadata type="JSON" default="Docker employee identities" >}}
@z

@x
Set the identities or public keys whose kit signatures you trust. The value is
a JSON array. Each entry describes either a keyless signer or a public key, and
a signature can match any entry.
@y
Set the identities or public keys whose kit signatures you trust. The value is
a JSON array. Each entry describes either a keyless signer or a public key, and
a signature can match any entry.
@z

@x
For a keyless signer, specify both the identity and its OpenID Connect issuer:
@y
For a keyless signer, specify both the identity and its OpenID Connect issuer:
@z

@x
```console
$ sbx settings set kit.trustedSigners \
    '[{"identity":"release-bot@example.com","issuer":"https://accounts.google.com"}]'
```
@y
```console
$ sbx settings set kit.trustedSigners \
    '[{"identity":"release-bot@example.com","issuer":"https://accounts.google.com"}]'
```
@z

@x
For a public key:
@y
For a public key:
@z

@x
```console
$ sbx settings set kit.trustedSigners '[{"key":"/path/to/cosign.pub"}]'
```
@y
```console
$ sbx settings set kit.trustedSigners '[{"key":"/path/to/cosign.pub"}]'
```
@z

@x
Each command replaces the whole list. To trust both, include both objects in
one array. The default policy trusts Docker employee identities ending in
`@docker.com`, attested by Google's issuer. Setting trusted signers alone
doesn't require signatures: also enable
[kit.requireSignature](#kitrequiresignature).
@y
Each command replaces the whole list. To trust both, include both objects in
one array. The default policy trusts Docker employee identities ending in
`@docker.com`, attested by Google's issuer. Setting trusted signers alone
doesn't require signatures: also enable
[kit.requireSignature](#kitrequiresignature).
@z

@x
#### kit.ignoreTransparencyLog {.wrap-anywhere}
@y
#### kit.ignoreTransparencyLog {.wrap-anywhere}
@z

@x
{{< setting-metadata type="boolean" default="false" >}}
@y
{{< setting-metadata type="boolean" default="false" >}}
@z

@x
Use this for private kits whose keyless signatures were created with
`--tlog-upload=false`, so verification doesn't require a public Rekor
transparency log entry:
@y
Use this for private kits whose keyless signatures were created with
`--tlog-upload=false`, so verification doesn't require a public Rekor
transparency log entry:
@z

@x
```console
$ sbx settings set kit.ignoreTransparencyLog true
```
@y
```console
$ sbx settings set kit.ignoreTransparencyLog true
```
@z

@x
Signature and signer verification still apply. These signatures must provide a
timestamp from a timestamp authority instead of a transparency log timestamp.
Leave this at `false` when your signing workflow uses the public transparency
log. It has no effect on signatures verified with a public key.
@y
Signature and signer verification still apply. These signatures must provide a
timestamp from a timestamp authority instead of a transparency log timestamp.
Leave this at `false` when your signing workflow uses the public transparency
log. It has no effect on signatures verified with a public key.
@z

@x
### Credential transport
@y
### Credential transport
@z

@x
#### secret.allowPlaintextHTTP {.wrap-anywhere}
@y
#### secret.allowPlaintextHTTP {.wrap-anywhere}
@z

@x
{{< setting-metadata type="string" default="none" >}}
@y
{{< setting-metadata type="string" default="none" >}}
@z

@x
Control whether the proxy can inject host credentials into plaintext HTTP
requests from local sandboxes.
@y
Control whether the proxy can inject host credentials into plaintext HTTP
requests from local sandboxes.
@z

@x
- `none` (default) limits injection to HTTPS.
- `localhost` also permits injection over HTTP to `localhost` and
  `host.docker.internal`. Use one of these hostnames in the HTTP URL.
  Plaintext HTTP requests to loopback IP addresses are outside this mode.
- `all` also permits injection over HTTP to any host that matches the
  credential's rules and passes network policy.
@y
- `none` (default) limits injection to HTTPS.
- `localhost` also permits injection over HTTP to `localhost` and
  `host.docker.internal`. Use one of these hostnames in the HTTP URL.
  Plaintext HTTP requests to loopback IP addresses are outside this mode.
- `all` also permits injection over HTTP to any host that matches the
  credential's rules and passes network policy.
@z

@x
For example, permit injection for a local service that uses HTTP.
@y
For example, permit injection for a local service that uses HTTP.
@z

@x
```console
$ sbx settings set secret.allowPlaintextHTTP localhost
```
@y
```console
$ sbx settings set secret.allowPlaintextHTTP localhost
```
@z

@x
Anyone who can observe the plaintext HTTP request, including an upstream proxy
on its route, can read the credential. Use the narrowest mode your service
needs. For requests from a sandbox, the proxy requires HTTPS to inject registry
credentials and Docker sign-in tokens in every mode. Managed OAuth token
exchanges also require HTTPS.
@y
Anyone who can observe the plaintext HTTP request, including an upstream proxy
on its route, can read the credential. Use the narrowest mode your service
needs. For requests from a sandbox, the proxy requires HTTPS to inject registry
credentials and Docker sign-in tokens in every mode. Managed OAuth token
exchanges also require HTTPS.
@z

@x
Changes apply to running local sandboxes without a restart. To restore
HTTPS-only injection, set the value to `none` or run
`sbx settings unset secret.allowPlaintextHTTP`. For more on allowed requests,
see [how credential injection works](/manuals/sandboxes/credentials/injection.md).
@y
Changes apply to running local sandboxes without a restart. To restore
HTTPS-only injection, set the value to `none` or run
`sbx settings unset secret.allowPlaintextHTTP`. For more on allowed requests,
see [how credential injection works](/manuals/sandboxes/credentials/injection.md).
@z

@x
### Custom secrets
@y
### Custom secrets
@z

@x
#### secret.custom.defaultHeaders {.wrap-anywhere}
@y
#### secret.custom.defaultHeaders {.wrap-anywhere}
@z

@x
{{< setting-metadata type="JSON"
  default="[\"Authorization\",\"X-Api-Key\",\"Api-Key\",\"X-Auth-Token\",\"Private-Token\",\"X-Goog-Api-Key\",\"DD-API-KEY\"]" >}}
@y
{{< setting-metadata type="JSON"
  default="[\"Authorization\",\"X-Api-Key\",\"Api-Key\",\"X-Auth-Token\",\"Private-Token\",\"X-Goog-Api-Key\",\"DD-API-KEY\"]" >}}
@z

@x
Choose the request headers into which the proxy substitutes local custom
secrets stored without explicit header bindings. The value is a JSON array of
HTTP header names. For example, restrict these secrets to `Authorization`:
@y
Choose the request headers into which the proxy substitutes local custom
secrets stored without explicit header bindings. The value is a JSON array of
HTTP header names. For example, restrict these secrets to `Authorization`:
@z

@x
```console
$ sbx settings set secret.custom.defaultHeaders '["Authorization"]'
```
@y
```console
$ sbx settings set secret.custom.defaultHeaders '["Authorization"]'
```
@z

@x
The array replaces the whole list. Set it to `[]` to require explicit
`sbx secret set-custom --header` bindings: secrets that follow the defaults
aren't substituted into any header. Explicit bindings and cloud custom secrets
aren't affected. See [choose request headers](/manuals/sandboxes-cli/configuration/credentials/custom-secrets.md#choose-request-headers)
for binding commands and headers the proxy rejects.
@y
The array replaces the whole list. Set it to `[]` to require explicit
`sbx secret set-custom --header` bindings: secrets that follow the defaults
aren't substituted into any header. Explicit bindings and cloud custom secrets
aren't affected. See [choose request headers](/manuals/sandboxes-cli/configuration/credentials/custom-secrets.md#choose-request-headers)
for binding commands and headers the proxy rejects.
@z

@x
Changes apply to existing local sandboxes without a restart. If the setting
can't be read or contains an invalid list, secrets that depend on it aren't
substituted until a valid setting can be read again.
@y
Changes apply to existing local sandboxes without a restart. If the setting
can't be read or contains an invalid list, secrets that depend on it aren't
substituted until a valid setting can be read again.
@z

@x
### Model server
@y
### Model server
@z

@x
#### model.server.enabled {.wrap-anywhere}
@y
#### model.server.enabled {.wrap-anywhere}
@z

@x
{{< setting-metadata type="boolean" default="true" >}}
@y
{{< setting-metadata type="boolean" default="true" >}}
@z

@x
Set this to `false` to turn off the bundled model service and skip its runtime
download. Changes require a daemon restart. This setting has no environment
variable override.
@y
Set this to `false` to turn off the bundled model service and skip its runtime
download. Changes require a daemon restart. This setting has no environment
variable override.
@z

@x
See [Disable the bundled service](models.md#disable-the-bundled-service) for
commands and how this affects your model choices.
@y
See [Disable the bundled service](models.md#disable-the-bundled-service) for
commands and how this affects your model choices.
@z

@x
### MCP gateway
@y
### MCP gateway
@z

@x
#### mcp.forceLocalGateway {.wrap-anywhere}
@y
#### mcp.forceLocalGateway {.wrap-anywhere}
@z

@x
{{< setting-metadata type="boolean" default="false" >}}
@y
{{< setting-metadata type="boolean" default="false" >}}
@z

@x
Set this to `true` to use the local MCP gateway when your account would
otherwise use the SaaS gateway:
@y
Set this to `true` to use the local MCP gateway when your account would
otherwise use the SaaS gateway:
@z

@x
```console
$ sbx settings set mcp.forceLocalGateway true
$ sbx daemon restart
```
@y
```console
$ sbx settings set mcp.forceLocalGateway true
$ sbx daemon restart
```
@z

@x
The daemon caches its gateway selection, so a restart is required after changing
this setting. It doesn't override a gateway selected by organization governance.
Set it back to `false` and restart to return to automatic selection. See
[MCP gateway](../mcp-gateway.md) for server registration and agent setup.
@y
The daemon caches its gateway selection, so a restart is required after changing
this setting. It doesn't override a gateway selected by organization governance.
Set it back to `false` and restart to return to automatic selection. See
[MCP gateway](../mcp-gateway.md) for server registration and agent setup.
@z

@x
### Daemon logging
@y
### Daemon logging
@z

@x
These settings control rotation of `daemon.log`, not logs written by the CLI
or processes inside a sandbox. Changes take effect after `sbx daemon restart`.
The backup count and age limits apply together: a rotated log is removed when
it exceeds either limit.
@y
These settings control rotation of `daemon.log`, not logs written by the CLI
or processes inside a sandbox. Changes take effect after `sbx daemon restart`.
The backup count and age limits apply together: a rotated log is removed when
it exceeds either limit.
@z

@x
#### daemon.log.maxSizeMB {.wrap-anywhere}
@y
#### daemon.log.maxSizeMB {.wrap-anywhere}
@z

@x
{{< setting-metadata type="integer" default="50" >}}
@y
{{< setting-metadata type="integer" default="50" >}}
@z

@x
Set the size in MB at which the daemon log rotates. The minimum is `1`:
@y
Set the size in MB at which the daemon log rotates. The minimum is `1`:
@z

@x
```console
$ sbx settings set daemon.log.maxSizeMB 100
$ sbx daemon restart
```
@y
```console
$ sbx settings set daemon.log.maxSizeMB 100
$ sbx daemon restart
```
@z

@x
#### daemon.log.maxBackups {.wrap-anywhere}
@y
#### daemon.log.maxBackups {.wrap-anywhere}
@z

@x
{{< setting-metadata type="integer" default="3" >}}
@y
{{< setting-metadata type="integer" default="3" >}}
@z

@x
Set the maximum number of rotated daemon logs to keep. The value must be zero
or greater. A value of `0` removes the count limit, but the age limit still
applies:
@y
Set the maximum number of rotated daemon logs to keep. The value must be zero
or greater. A value of `0` removes the count limit, but the age limit still
applies:
@z

@x
```console
$ sbx settings set daemon.log.maxBackups 5
$ sbx daemon restart
```
@y
```console
$ sbx settings set daemon.log.maxBackups 5
$ sbx daemon restart
```
@z

@x
#### daemon.log.maxAgeDays {.wrap-anywhere}
@y
#### daemon.log.maxAgeDays {.wrap-anywhere}
@z

@x
{{< setting-metadata type="integer" default="0" >}}
@y
{{< setting-metadata type="integer" default="0" >}}
@z

@x
Set how many days to keep rotated daemon logs, from `0` to `3650`. A value of
`0` removes the age limit, but the backup count limit still applies:
@y
Set how many days to keep rotated daemon logs, from `0` to `3650`. A value of
`0` removes the age limit, but the backup count limit still applies:
@z

@x
```console
$ sbx settings set daemon.log.maxAgeDays 30
$ sbx daemon restart
```
@y
```console
$ sbx settings set daemon.log.maxAgeDays 30
$ sbx daemon restart
```
@z

@x
### Telemetry
@y
### Telemetry
@z

@x
#### telemetry.disabled {.wrap-anywhere}
@y
#### telemetry.disabled {.wrap-anywhere}
@z

@x
{{< setting-metadata type="boolean" default="false" >}}
@y
{{< setting-metadata type="boolean" default="false" >}}
@z

@x
Set this to `true` to persistently disable telemetry for the local CLI and
daemon:
@y
Set this to `true` to persistently disable telemetry for the local CLI and
daemon:
@z

@x
```console
$ sbx settings set telemetry.disabled true
$ sbx daemon restart
```
@y
```console
$ sbx settings set telemetry.disabled true
$ sbx daemon restart
```
@z

@x
The next CLI invocation uses the saved preference. A running daemon keeps its
previous telemetry setting until you restart it.
@y
The next CLI invocation uses the saved preference. A running daemon keeps its
previous telemetry setting until you restart it.
@z

@x
See [telemetry collection](../faq.md#does-the-cli-collect-telemetry)
for what the CLI collects.
@y
See [telemetry collection](../faq.md#does-the-cli-collect-telemetry)
for what the CLI collects.
@z

@x
### Diagnostics
@y
### Diagnostics
@z

@x
#### diagnostics.autoUpload {.wrap-anywhere}
@y
#### diagnostics.autoUpload {.wrap-anywhere}
@z

@x
{{< setting-metadata type="string" default="Empty string" >}}
@y
{{< setting-metadata type="string" default="Empty string" >}}
@z

@x
Choose whether Docker Sandboxes may automatically upload diagnostic bundles
after eligible daemon errors:
@y
Choose whether Docker Sandboxes may automatically upload diagnostic bundles
after eligible daemon errors:
@z

@x
- `yes`: Consent to automatic uploads.
- `no`: Decline automatic uploads and suppress further consent prompts.
- Empty string: No recorded decision. Docker Sandboxes may prompt for consent,
  but doesn't automatically upload without it.
@y
- `yes`: Consent to automatic uploads.
- `no`: Decline automatic uploads and suppress further consent prompts.
- Empty string: No recorded decision. Docker Sandboxes may prompt for consent,
  but doesn't automatically upload without it.
@z

@x
For example, decline automatic uploads:
@y
For example, decline automatic uploads:
@z

@x
```console
$ sbx settings set diagnostics.autoUpload no
```
@y
```console
$ sbx settings set diagnostics.autoUpload no
```
@z

@x
Use `sbx settings unset diagnostics.autoUpload` to clear the decision. Read
[automatic diagnostics uploads](../troubleshooting.md#enable-automatic-diagnostics-uploads)
for what bundles contain before opting in. This controls automatic uploads,
not an explicit `sbx diagnose --upload` request.
@y
Use `sbx settings unset diagnostics.autoUpload` to clear the decision. Read
[automatic diagnostics uploads](../troubleshooting.md#enable-automatic-diagnostics-uploads)
for what bundles contain before opting in. This controls automatic uploads,
not an explicit `sbx diagnose --upload` request.
@z

@x
#### diagnostics.autoUploadErrorCooldownInDays {.wrap-anywhere}
@y
#### diagnostics.autoUploadErrorCooldownInDays {.wrap-anywhere}
@z

@x
{{< setting-metadata type="integer" default="1" >}}
@y
{{< setting-metadata type="integer" default="1" >}}
@z

@x
Increase this value to upload automatic diagnostic bundles less frequently.
For example, allow at most one automatic upload per seven days:
@y
Increase this value to upload automatic diagnostic bundles less frequently.
For example, allow at most one automatic upload per seven days:
@z

@x
```console
$ sbx settings set diagnostics.autoUploadErrorCooldownInDays 7
```
@y
```console
$ sbx settings set diagnostics.autoUploadErrorCooldownInDays 7
```
@z

@x
The cooldown applies across all eligible errors, not separately to each error
type. Values below one are treated as one day. This setting doesn't grant
upload consent: [diagnostics.autoUpload](#diagnosticsautoupload) must be `yes`.
@y
The cooldown applies across all eligible errors, not separately to each error
type. Values below one are treated as one day. This setting doesn't grant
upload consent: [diagnostics.autoUpload](#diagnosticsautoupload) must be `yes`.
@z

@x
### Outbound connections
@y
### Outbound connections
@z

@x
#### egress.stalledConnectionTimeoutSeconds {.wrap-anywhere}
@y
#### egress.stalledConnectionTimeoutSeconds {.wrap-anywhere}
@z

@x
{{< setting-metadata type="integer" default="30" >}}
@y
{{< setting-metadata type="integer" default="30" >}}
@z

@x
Set how many seconds an outbound TCP connection from a local sandbox can go
without the remote end acknowledging data before the connection closes. This
bounds how long a connection stranded by a host network change, such as a VPN
connecting, can hang.
@y
Set how many seconds an outbound TCP connection from a local sandbox can go
without the remote end acknowledging data before the connection closes. This
bounds how long a connection stranded by a host network change, such as a VPN
connecting, can hang.
@z

@x
Use a value from `0` to `3600`. Set `0` to disable the timeout. For example,
increase the timeout to tolerate longer network interruptions:
@y
Use a value from `0` to `3600`. Set `0` to disable the timeout. For example,
increase the timeout to tolerate longer network interruptions:
@z

@x
```console
$ sbx settings set egress.stalledConnectionTimeoutSeconds 90
$ sbx daemon restart
```
@y
```console
$ sbx settings set egress.stalledConnectionTimeoutSeconds 90
$ sbx daemon restart
```
@z

@x
Changes apply to sandboxes created after the change. For existing sandboxes,
restart the daemon to rebuild their network proxies with the updated value.
@y
Changes apply to sandboxes created after the change. For existing sandboxes,
restart the daemon to rebuild their network proxies with the updated value.
@z

@x
A network outage longer than the timeout can close long-lived connections,
including streams and uploads. On Linux, the timeout also closes a connection
if the remote end stops reading data for longer than the timeout. Increase the
value or disable the timeout if you need connections to survive these pauses.
@y
A network outage longer than the timeout can close long-lived connections,
including streams and uploads. On Linux, the timeout also closes a connection
if the remote end stops reading data for longer than the timeout. Increase the
value or disable the timeout if you need connections to survive these pauses.
@z

@x
### Upstream proxies and TLS
@y
### Upstream proxies and TLS
@z

@x
Upstream proxy support is experimental. Use these settings to control how
outbound traffic reaches the network. See [upstream proxies](upstream-proxy.md)
for setup and [when changes take effect](upstream-proxy.md#when-changes-take-effect).
@y
Upstream proxy support is experimental. Use these settings to control how
outbound traffic reaches the network. See [upstream proxies](upstream-proxy.md)
for setup and [when changes take effect](upstream-proxy.md#when-changes-take-effect).
@z

@x
The standard `HTTP_PROXY`, `HTTPS_PROXY`, and `NO_PROXY` variables and their
lowercase forms are fallbacks for proxy selection, not direct overrides of the
`proxy` and `no_proxy` settings.
@y
The standard `HTTP_PROXY`, `HTTPS_PROXY`, and `NO_PROXY` variables and their
lowercase forms are fallbacks for proxy selection, not direct overrides of the
`proxy` and `no_proxy` settings.
@z

@x
#### proxy {.wrap-anywhere}
@y
#### proxy {.wrap-anywhere}
@z

@x
{{< setting-metadata type="string" default="Empty string" >}}
@y
{{< setting-metadata type="string" default="Empty string" >}}
@z

@x
Set a shared upstream proxy when both sandbox traffic and host-side Docker
Sandboxes traffic should pass through it:
@y
Set a shared upstream proxy when both sandbox traffic and host-side Docker
Sandboxes traffic should pass through it:
@z

@x
```console
$ sbx settings set proxy http://proxy.corp:3128
$ sbx daemon restart
```
@y
```console
$ sbx settings set proxy http://proxy.corp:3128
$ sbx daemon restart
```
@z

@x
The value can be an HTTP, HTTPS, or SOCKS5 proxy URL, a PAC source, `system` to
use the operating system's proxy, or `direct` to bypass upstream proxies. An
empty value falls back to the standard proxy environment variables and then the
operating system's proxy settings.
@y
The value can be an HTTP, HTTPS, or SOCKS5 proxy URL, a PAC source, `system` to
use the operating system's proxy, or `direct` to bypass upstream proxies. An
empty value falls back to the standard proxy environment variables and then the
operating system's proxy settings.
@z

@x
The scope-specific settings below take precedence over this shared value.
See [proxy value formats](upstream-proxy.md#set-a-proxy-manually) and
[proxy precedence](upstream-proxy.md#precedence).
@y
The scope-specific settings below take precedence over this shared value.
See [proxy value formats](upstream-proxy.md#set-a-proxy-manually) and
[proxy precedence](upstream-proxy.md#precedence).
@z

@x
#### proxy.sandbox {.wrap-anywhere}
@y
#### proxy.sandbox {.wrap-anywhere}
@z

@x
{{< setting-metadata type="string" default="Empty string"
  env="DOCKER_SANDBOXES_PROXY" >}}
@y
{{< setting-metadata type="string" default="Empty string"
  env="DOCKER_SANDBOXES_PROXY" >}}
@z

@x
Use this when traffic from inside sandboxes needs a different route from the
daemon and CLI. For example, send sandbox traffic through a SOCKS5 proxy:
@y
Use this when traffic from inside sandboxes needs a different route from the
daemon and CLI. For example, send sandbox traffic through a SOCKS5 proxy:
@z

@x
```console
$ sbx settings set proxy.sandbox socks5h://proxy.corp:1080
$ sbx daemon restart
```
@y
```console
$ sbx settings set proxy.sandbox socks5h://proxy.corp:1080
$ sbx daemon restart
```
@z

@x
With `socks5h://`, the proxy resolves destination names. Use `direct` to bypass
the shared proxy for sandbox traffic, or unset this setting to inherit `proxy`.
It doesn't affect daemon traffic. Sandboxes created after the change use the
updated value; existing sandbox proxies require a daemon restart.
@y
With `socks5h://`, the proxy resolves destination names. Use `direct` to bypass
the shared proxy for sandbox traffic, or unset this setting to inherit `proxy`.
It doesn't affect daemon traffic. Sandboxes created after the change use the
updated value; existing sandbox proxies require a daemon restart.
@z

@x
#### proxy.daemon {.wrap-anywhere}
@y
#### proxy.daemon {.wrap-anywhere}
@z

@x
{{< setting-metadata type="string" default="Empty string" >}}
@y
{{< setting-metadata type="string" default="Empty string" >}}
@z

@x
Use this to route the daemon's requests, such as image pulls, separately from
sandbox traffic. Host CLI connections, including connections to cloud sandboxes,
also use this scope. See [traffic scopes](upstream-proxy.md).
@y
Use this to route the daemon's requests, such as image pulls, separately from
sandbox traffic. Host CLI connections, including connections to cloud sandboxes,
also use this scope. See [traffic scopes](upstream-proxy.md).
@z

@x
For example, keep a shared proxy for sandbox traffic while letting the daemon
connect directly:
@y
For example, keep a shared proxy for sandbox traffic while letting the daemon
connect directly:
@z

@x
```console
$ sbx settings set proxy.daemon direct
$ sbx daemon restart
```
@y
```console
$ sbx settings set proxy.daemon direct
$ sbx daemon restart
```
@z

@x
Unset this setting to inherit `proxy`. Supported CLI requests use changes on
the next invocation; the daemon's own requests require a restart.
@y
Unset this setting to inherit `proxy`. Supported CLI requests use changes on
the next invocation; the daemon's own requests require a restart.
@z

@x
#### proxy.sshDirect {.wrap-anywhere}
@y
#### proxy.sshDirect {.wrap-anywhere}
@z

@x
{{< setting-metadata type="boolean" default="false" >}}
@y
{{< setting-metadata type="boolean" default="false" >}}
@z

@x
Set this to `true` to bypass the upstream proxy for cloud SSH connections.
Other host CLI requests keep using the configured proxy. Changes apply on the
next SSH connection without a daemon restart. For setup, see
[Cloud SSH](upstream-proxy.md#cloud-ssh).
@y
Set this to `true` to bypass the upstream proxy for cloud SSH connections.
Other host CLI requests keep using the configured proxy. Changes apply on the
next SSH connection without a daemon restart. For setup, see
[Cloud SSH](upstream-proxy.md#cloud-ssh).
@z

@x
#### no_proxy {.wrap-anywhere}
@y
#### no_proxy {.wrap-anywhere}
@z

@x
{{< setting-metadata type="string" default="Empty string" >}}
@y
{{< setting-metadata type="string" default="Empty string" >}}
@z

@x
List destinations that should bypass the selected upstream proxy. Use a
comma-separated string of hosts, domain suffixes, IP addresses, or CIDR ranges:
@y
List destinations that should bypass the selected upstream proxy. Use a
comma-separated string of hosts, domain suffixes, IP addresses, or CIDR ranges:
@z

@x
```console
$ sbx settings set no_proxy "registry.internal,10.0.0.0/8"
$ sbx daemon restart
```
@y
```console
$ sbx settings set no_proxy "registry.internal,10.0.0.0/8"
$ sbx daemon restart
```
@z

@x
This shared list applies to sandbox and daemon traffic unless a scope-specific
list replaces it. A value of `*` bypasses the upstream proxy for all destinations.
Proxy exclusions don't grant network access: sandbox requests must still pass
network policy. For how network policy is set, see
[Sandbox governance](../../ai-governance/_index.md).
@y
This shared list applies to sandbox and daemon traffic unless a scope-specific
list replaces it. A value of `*` bypasses the upstream proxy for all destinations.
Proxy exclusions don't grant network access: sandbox requests must still pass
network policy. For how network policy is set, see
[Sandbox governance](../../ai-governance/_index.md).
@z

@x
#### no_proxy.sandbox {.wrap-anywhere}
@y
#### no_proxy.sandbox {.wrap-anywhere}
@z

@x
{{< setting-metadata type="string" default="Empty string"
  env="DOCKER_SANDBOXES_NO_PROXY" >}}
@y
{{< setting-metadata type="string" default="Empty string"
  env="DOCKER_SANDBOXES_NO_PROXY" >}}
@z

@x
Use this when only sandbox traffic should bypass the upstream proxy for a set
of destinations. For example, connect directly to cluster services:
@y
Use this when only sandbox traffic should bypass the upstream proxy for a set
of destinations. For example, connect directly to cluster services:
@z

@x
```console
$ sbx settings set no_proxy.sandbox "*.svc.cluster.local"
$ sbx daemon restart
```
@y
```console
$ sbx settings set no_proxy.sandbox "*.svc.cluster.local"
$ sbx daemon restart
```
@z

@x
A non-empty value replaces the shared `no_proxy` list for sandbox traffic; it
doesn't append to it. Include any shared exclusions that sandboxes still need.
Unset it to inherit `no_proxy` again. Existing sandbox proxies require a daemon
restart.
@y
A non-empty value replaces the shared `no_proxy` list for sandbox traffic; it
doesn't append to it. Include any shared exclusions that sandboxes still need.
Unset it to inherit `no_proxy` again. Existing sandbox proxies require a daemon
restart.
@z

@x
#### no_proxy.daemon {.wrap-anywhere}
@y
#### no_proxy.daemon {.wrap-anywhere}
@z

@x
{{< setting-metadata type="string" default="Empty string" >}}
@y
{{< setting-metadata type="string" default="Empty string" >}}
@z

@x
Use this when the daemon and supported CLI requests need different proxy
exclusions from sandbox traffic. For example, pull images directly from an
internal registry:
@y
Use this when the daemon and supported CLI requests need different proxy
exclusions from sandbox traffic. For example, pull images directly from an
internal registry:
@z

@x
```console
$ sbx settings set no_proxy.daemon "registry.internal"
$ sbx daemon restart
```
@y
```console
$ sbx settings set no_proxy.daemon "registry.internal"
$ sbx daemon restart
```
@z

@x
A non-empty value replaces the shared `no_proxy` list for this scope. It doesn't
change sandbox exclusions. Unset it to inherit `no_proxy` again. Supported CLI
requests use changes on the next invocation; daemon requests require a restart.
@y
A non-empty value replaces the shared `no_proxy` list for this scope. It doesn't
change sandbox exclusions. Unset it to inherit `no_proxy` again. Supported CLI
requests use changes on the next invocation; daemon requests require a restart.
@z

@x
#### proxy.integratedAuth {.wrap-anywhere}
@y
#### proxy.integratedAuth {.wrap-anywhere}
@z

@x
{{< setting-metadata type="boolean" default="false" >}}
@y
{{< setting-metadata type="boolean" default="false" >}}
@z

@x
Turn this on when a corporate proxy requires NTLM or Kerberos authentication
using your Windows sign-in identity:
@y
Turn this on when a corporate proxy requires NTLM or Kerberos authentication
using your Windows sign-in identity:
@z

@x
```console
$ sbx settings set proxy.integratedAuth true
$ sbx daemon restart
```
@y
```console
$ sbx settings set proxy.integratedAuth true
$ sbx daemon restart
```
@z

@x
It applies to both sandbox and daemon proxy traffic. Authentication happens on
the host, so the Windows credentials don't enter the sandbox. It has no effect
on macOS or Linux. For cross-platform authentication with credentials in a
proxy URL, see [proxy authentication](upstream-proxy.md#authentication).
@y
It applies to both sandbox and daemon proxy traffic. Authentication happens on
the host, so the Windows credentials don't enter the sandbox. It has no effect
on macOS or Linux. For cross-platform authentication with credentials in a
proxy URL, see [proxy authentication](upstream-proxy.md#authentication).
@z

@x
#### tls.allowNegativeSerial {.wrap-anywhere}
@y
#### tls.allowNegativeSerial {.wrap-anywhere}
@z

@x
{{< setting-metadata type="boolean" default="false"
  env="DOCKER_SANDBOXES_TLS_ALLOW_NEGATIVE_SERIAL" >}}
@y
{{< setting-metadata type="boolean" default="false"
  env="DOCKER_SANDBOXES_TLS_ALLOW_NEGATIVE_SERIAL" >}}
@z

@x
Use this compatibility setting when HTTPS requests fail with
`x509: negative serial number` because a TLS-inspecting proxy issues
certificates with negative serial numbers:
@y
Use this compatibility setting when HTTPS requests fail with
`x509: negative serial number` because a TLS-inspecting proxy issues
certificates with negative serial numbers:
@z

@x
```console
$ sbx settings set tls.allowNegativeSerial true
$ sbx daemon restart
```
@y
```console
$ sbx settings set tls.allowNegativeSerial true
$ sbx daemon restart
```
@z

@x
It relaxes certificate validation to accept those serial numbers. It doesn't
make an untrusted certificate authority trusted or resolve other certificate
errors. For an untrusted internal CA, see
[certificate troubleshooting](../troubleshooting.md#api-calls-fail-with-a-certificate-error).
@y
It relaxes certificate validation to accept those serial numbers. It doesn't
make an untrusted certificate authority trusted or resolve other certificate
errors. For an untrusted internal CA, see
[certificate troubleshooting](../troubleshooting.md#api-calls-fail-with-a-certificate-error).
@z

@x
#### tls.postQuantumKeyExchange {.wrap-anywhere}
@y
#### tls.postQuantumKeyExchange {.wrap-anywhere}
@z

@x
{{< setting-metadata type="boolean" default="true" >}}
@y
{{< setting-metadata type="boolean" default="true" >}}
@z

@x
Set this to `false` if a firewall or TLS-inspecting proxy drops or stalls
Docker Sandboxes HTTPS connections because it can't handle post-quantum key
exchange:
@y
Set this to `false` if a firewall or TLS-inspecting proxy drops or stalls
Docker Sandboxes HTTPS connections because it can't handle post-quantum key
exchange:
@z

@x
```console
$ sbx settings set tls.postQuantumKeyExchange false
$ sbx daemon restart
```
@y
```console
$ sbx settings set tls.postQuantumKeyExchange false
$ sbx daemon restart
```
@z

@x
This disables post-quantum key exchange for TLS connections made by the host
CLI and daemon. Changes apply on the next CLI invocation and require a daemon
restart. Set it back to `true` and restart the daemon to restore the default.
@y
This disables post-quantum key exchange for TLS connections made by the host
CLI and daemon. Changes apply on the next CLI invocation and require a daemon
restart. Set it back to `true` and restart the daemon to restore the default.
@z

@x
### Shared agent skills
@y
### Shared agent skills
@z

@x
Shared agent skills are experimental.
@y
Shared agent skills are experimental.
@z

@x
#### skills.defaultMode {.wrap-anywhere}
@y
#### skills.defaultMode {.wrap-anywhere}
@z

@x
{{< setting-metadata type="string" default="readonly" >}}
@y
{{< setting-metadata type="string" default="readonly" >}}
@z

@x
Choose how future sandboxes use the shared agent skills store when you omit
`--skills`:
@y
Choose how future sandboxes use the shared agent skills store when you omit
`--skills`:
@z

@x
- `readonly`: Agents can read shared skills but can't change the store.
- `readwrite`: Agents can read and modify skills used by other sandboxes.
- `off`: Don't mount the shared store.
@y
- `readonly`: Agents can read shared skills but can't change the store.
- `readwrite`: Agents can read and modify skills used by other sandboxes.
- `off`: Don't mount the shared store.
@z

@x
For example, omit the shared store by default:
@y
For example, omit the shared store by default:
@z

@x
```console
$ sbx settings set skills.defaultMode off
```
@y
```console
$ sbx settings set skills.defaultMode off
```
@z

@x
An explicit `--skills` value or environment-file `skills` value overrides this
default. Existing sandboxes retain their mounts: recreate them to change their
access mode. See [share agent skills](../workflows/agent-skills.md) for setup
and the consequences of sharing a writable store.
@y
An explicit `--skills` value or environment-file `skills` value overrides this
default. Existing sandboxes retain their mounts: recreate them to change their
access mode. See [share agent skills](../workflows/agent-skills.md) for setup
and the consequences of sharing a writable store.
@z

@x
## Command reference
@y
## Command reference
@z

@x
### sbx settings ls
@y
### sbx settings ls
@z

@x
List settings. Alias: `sbx settings list`.
@y
List settings. Alias: `sbx settings list`.
@z

@x
Use `--json` for complete records as JSON, or `--no-trunc` for full text. These
options are mutually exclusive.
@y
Use `--json` for complete records as JSON, or `--no-trunc` for full text. These
options are mutually exclusive.
@z

@x
### sbx settings get \<KEY\>
@y
### sbx settings get \<KEY\>
@z

@x
Print one effective value.
@y
Print one effective value.
@z

@x
Use `--json` for the complete setting record.
@y
Use `--json` for the complete setting record.
@z

@x
### sbx settings set \<KEY\> \<VALUE\>
@y
### sbx settings set \<KEY\> \<VALUE\>
@z

@x
Write a user override.
@y
Write a user override.
@z

@x
Values are parsed as `bool`, `int`, `float`, `string`, or `json`, according to
the setting's type.
@y
Values are parsed as `bool`, `int`, `float`, `string`, or `json`, according to
the setting's type.
@z

@x
### sbx settings unset \<KEY\>
@y
### sbx settings unset \<KEY\>
@z

@x
Remove a user override.
@y
Remove a user override.
@z

@x
Use `sbx settings <COMMAND> --help` for command help.
@y
Use `sbx settings <COMMAND> --help` for command help.
@z
