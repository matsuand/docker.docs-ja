%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Default security posture
linkTitle: Defaults
@y
title: Default security posture
linkTitle: Defaults
@z

@x
description: What a sandbox permits and blocks before you change any settings.
keywords: docker sandboxes, security defaults, network policy, credentials, shared skills, sbx
@y
description: What a sandbox permits and blocks before you change any settings.
keywords: docker sandboxes, security defaults, network policy, credentials, shared skills, sbx
@z

@x
{{% include "sandboxes-local-scope.md" %}}
@y
{{% include "sandboxes-local-scope.md" %}}
@z

@x
When you run `sbx run claude` with no additional flags, Claude Code can edit
your current directory. Network connections, shared skills, and credentials
each have their own defaults.
@y
When you run `sbx run claude` with no additional flags, Claude Code can edit
your current directory. Network connections, shared skills, and credentials
each have their own defaults.
@z

@x
## Network defaults
@y
## Network defaults
@z

@x
All outbound TCP traffic, including HTTP, HTTPS, and SSH, is blocked unless an
explicit rule allows the destination. Outbound UDP is disabled by default. To
use it, turn on the [experimental UDP feature](/manuals/ai-governance/local/network-rules.md#allow-outbound-udp)
and add UDP allow rules. ICMP is blocked. DNS queries use the sandbox's internal
resolver, which enforces network policy.
@y
All outbound TCP traffic, including HTTP, HTTPS, and SSH, is blocked unless an
explicit rule allows the destination. Outbound UDP is disabled by default. To
use it, turn on the [experimental UDP feature](/manuals/ai-governance/local/network-rules.md#allow-outbound-udp)
and add UDP allow rules. ICMP is blocked. DNS queries use the sandbox's internal
resolver, which enforces network policy.
@z

@x
Run `sbx policy ls` to see the active network rules for your installation.
For how local, kit, and organization rules affect access, see
[Outbound network access](../network-access.md).
@y
Run `sbx policy ls` to see the active network rules for your installation.
For how local, kit, and organization rules affect access, see
[Outbound network access](../network-access.md).
@z

@x
## Workspace defaults
@y
## Workspace defaults
@z

@x
`sbx run` mounts the current directory when you don't pass a workspace path.
The agent can read, write, and delete any file within that directory, including
hidden files, configuration files, build scripts, and Git hooks.
@y
`sbx run` mounts the current directory when you don't pass a workspace path.
The agent can read, write, and delete any file within that directory, including
hidden files, configuration files, build scripts, and Git hooks.
@z

@x
Workspaces and extra host mounts are rejected by default if their resolved
paths overlap Docker Sandboxes configuration, state, or filesystem credential
directories, even for read-only access. A home-directory workspace can include
these directories. Choose a narrower project directory, or explicitly grant
access with
[`mounts.allowSensitiveState`](/manuals/sandboxes-cli/configuration/settings.md#mountsallowsensitivestate).
@y
Workspaces and extra host mounts are rejected by default if their resolved
paths overlap Docker Sandboxes configuration, state, or filesystem credential
directories, even for read-only access. A home-directory workspace can include
these directories. Choose a narrower project directory, or explicitly grant
access with
[`mounts.allowSensitiveState`](/manuals/sandboxes-cli/configuration/settings.md#mountsallowsensitivestate).
@z

@x
[Organization filesystem policies](/manuals/ai-governance/organization/policies/filesystem.md)
can also block workspace and extra host mounts. If you're governed, the policy
must allow the host path for the access the mount needs: `read` for a read-only
mount, or both `read` and `write` for a writable mount. A deny rule takes
precedence over an allow. Enabling `mounts.allowSensitiveState` doesn't bypass
these policies.
@y
[Organization filesystem policies](/manuals/ai-governance/organization/policies/filesystem.md)
can also block workspace and extra host mounts. If you're governed, the policy
must allow the host path for the access the mount needs: `read` for a read-only
mount, or both `read` and `write` for a writable mount. A deny rule takes
precedence over an allow. Enabling `mounts.allowSensitiveState` doesn't bypass
these policies.
@z

@x
When you omit the workspace path from `sbx create`, the sandbox doesn't mount a
host workspace. The agent uses the sandbox template's default working
directory. Docker-provided agent templates use `/home/agent/workspace`. If the
template doesn't define a usable absolute working directory, the daemon uses
that path. Files in this directory persist across stops and restarts and are
deleted when you remove the sandbox. See
[Workspace isolation](/manuals/sandboxes/security/isolation.md#workspace-isolation) for the available
workspace modes and what to review after a direct-mount session.
@y
When you omit the workspace path from `sbx create`, the sandbox doesn't mount a
host workspace. The agent uses the sandbox template's default working
directory. Docker-provided agent templates use `/home/agent/workspace`. If the
template doesn't define a usable absolute working directory, the daemon uses
that path. Files in this directory persist across stops and restarts and are
deleted when you remove the sandbox. See
[Workspace isolation](/manuals/sandboxes/security/isolation.md#workspace-isolation) for the available
workspace modes and what to review after a direct-mount session.
@z

@x
## Shared skills defaults
@y
## Shared skills defaults
@z

@x
Sandboxes created for supported agents mount a persistent shared skills store
read-only by default. The
[`skills.defaultMode`](/manuals/sandboxes-cli/configuration/settings.md#skillsdefaultmode) setting
can change this default,
and `--skills` overrides it for a sandbox at creation. A sandbox with `readwrite` access can change skills that other
participating sandboxes load, including those with `readonly` access. Use
`--skills=off` when creating a sandbox to omit the shared store. Existing
sandboxes retain their mounts until recreated. See
[Share agent skills](/manuals/sandboxes-cli/workflows/agent-skills.md).
@y
Sandboxes created for supported agents mount a persistent shared skills store
read-only by default. The
[`skills.defaultMode`](/manuals/sandboxes-cli/configuration/settings.md#skillsdefaultmode) setting
can change this default,
and `--skills` overrides it for a sandbox at creation. A sandbox with `readwrite` access can change skills that other
participating sandboxes load, including those with `readonly` access. Use
`--skills=off` when creating a sandbox to omit the shared store. Existing
sandboxes retain their mounts until recreated. See
[Share agent skills](/manuals/sandboxes-cli/workflows/agent-skills.md).
@z

@x
## Credential defaults
@y
## Credential defaults
@z

@x
For services configured with proxy-managed credentials, the host proxy adds
the credential to matching HTTPS requests. The agent cannot read the stored
value. A credential you put directly in a sandbox environment variable is
readable by processes in the sandbox.
@y
For services configured with proxy-managed credentials, the host proxy adds
the credential to matching HTTPS requests. The agent cannot read the stored
value. A credential you put directly in a sandbox environment variable is
readable by processes in the sandbox.
@z

@x
SSH agent forwarding is enabled by default. When a host SSH agent is
available and forwarded, sandbox processes can ask it to authenticate or
sign data. The private keys stay on the host.
See [Credential isolation](isolation.md#credential-isolation).
@y
SSH agent forwarding is enabled by default. When a host SSH agent is
available and forwarded, sandbox processes can ask it to authenticate or
sign data. The private keys stay on the host.
See [Credential isolation](isolation.md#credential-isolation).
@z

@x
See [Credentials](/manuals/sandboxes-cli/configuration/credentials/_index.md) for setup instructions.
@y
See [Credentials](/manuals/sandboxes-cli/configuration/credentials/_index.md) for setup instructions.
@z

@x
## Agent capabilities inside the sandbox
@y
## Agent capabilities inside the sandbox
@z

@x
The agent runs with full control inside the sandbox VM:
@y
The agent runs with full control inside the sandbox VM:
@z

@x
- `sudo` access (the agent runs as a non-root user with sudo privileges)
- A private Docker Engine for building images and running containers
- Package installation through `apt`, `pip`, `npm`, and other package managers
- Full read and write access to the VM filesystem
@y
- `sudo` access (the agent runs as a non-root user with sudo privileges)
- A private Docker Engine for building images and running containers
- Package installation through `apt`, `pip`, `npm`, and other package managers
- Full read and write access to the VM filesystem
@z

@x
Everything the agent installs or creates inside the VM, including packages,
Docker images, mountless workspace files, and configuration changes, persists
across stop and restart cycles. When you remove the sandbox with `sbx rm`, the
VM and its contents are deleted. Direct-mounted workspace files and the shared
skills store remain on the host, as do repositories used as clone sources.
@y
Everything the agent installs or creates inside the VM, including packages,
Docker images, mountless workspace files, and configuration changes, persists
across stop and restart cycles. When you remove the sandbox with `sbx rm`, the
VM and its contents are deleted. Direct-mounted workspace files and the shared
skills store remain on the host, as do repositories used as clone sources.
@z

@x
## What is blocked by default
@y
## What is blocked by default
@z

@x
The following are blocked for all sandboxes and cannot be changed through
policy configuration:
@y
The following are blocked for all sandboxes and cannot be changed through
policy configuration:
@z

@x
- Host filesystem access outside explicitly mounted workspaces and the shared
  skills store
- Host Docker daemon
- Direct network communication between sandboxes
- Direct external ICMP connections
@y
- Host filesystem access outside explicitly mounted workspaces and the shared
  skills store
- Host Docker daemon
- Direct network communication between sandboxes
- Direct external ICMP connections
@z

@x
Outbound TCP to destinations not in the allow list is also blocked by default,
but you can add allow rules with `sbx policy allow`.
@y
Outbound TCP to destinations not in the allow list is also blocked by default,
but you can add allow rules with `sbx policy allow`.
@z
