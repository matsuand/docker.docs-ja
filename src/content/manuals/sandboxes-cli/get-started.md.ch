%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
---
title: Explore a local sandbox with the CLI
linkTitle: Explore a local sandbox
weight: 20
aliases:
  - /ai/sandboxes/get-started/
description: Start a coding agent, explore workspace isolation, and control network access in a local sandbox.
keywords: sandbox, sbx, get started, credentials, clone mode, network policy
---
@y
---
title: Explore a local sandbox with the CLI
linkTitle: Explore a local sandbox
weight: 20
aliases:
  - /ai/sandboxes/get-started/
description: Start a coding agent, explore workspace isolation, and control network access in a local sandbox.
keywords: sandbox, sbx, get started, credentials, clone mode, network policy
---
@z

@x
Run Claude Code on a local project, then inspect the files and network
destinations the agent can reach. The sandbox has its own Docker daemon and
filesystem, so the agent can build containers and install packages inside
the sandbox. To start on Docker-managed infrastructure, follow the
[cloud walkthrough](cloud/_index.md#get-started).
@y
Run Claude Code on a local project, then inspect the files and network
destinations the agent can reach. The sandbox has its own Docker daemon and
filesystem, so the agent can build containers and install packages inside
the sandbox. To start on Docker-managed infrastructure, follow the
[cloud walkthrough](cloud/_index.md#get-started).
@z

@x
## Prerequisites
@y
## Prerequisites
@z

@x
[Install the `sbx` CLI](install.md) and sign in to Docker.
@y
[Install the `sbx` CLI](install.md) and sign in to Docker.
@z

@x
## Run your first sandbox
@y
## Run your first sandbox
@z

@x
Open a project directory you're comfortable sharing. Claude Code can edit
or delete files in this directory [without asking for approval](agents/claude-code.md#default-startup-command).
For other ways to work with your files, see [Workspaces and files](/manuals/sandboxes/workspaces.md).
@y
Open a project directory you're comfortable sharing. Claude Code can edit
or delete files in this directory [without asking for approval](agents/claude-code.md#default-startup-command).
For other ways to work with your files, see [Workspaces and files](/manuals/sandboxes/workspaces.md).
@z

@x
The examples use `my-sandbox`. If that name is taken, choose a different
name and use it throughout the walkthrough.
@y
The examples use `my-sandbox`. If that name is taken, choose a different
name and use it throughout the walkthrough.
@z

@x
- For Docker AI Models, run `sbx run --name my-sandbox --kit docker/inference claude`.
- For an Anthropic API key, run `sbx secret set anthropic` to save the key,
  then run `sbx run --name my-sandbox claude`.
- For a supported Claude subscription, run `sbx run --name my-sandbox claude`
  and enter `/login` in Claude Code.
@y
- For Docker AI Models, run `sbx run --name my-sandbox --kit docker/inference claude`.
- For an Anthropic API key, run `sbx secret set anthropic` to save the key,
  then run `sbx run --name my-sandbox claude`.
- For a supported Claude subscription, run `sbx run --name my-sandbox claude`
  and enter `/login` in Claude Code.
@z

@x
GitHub access is optional. To let the agent work with repositories using
your authenticated GitHub CLI, see [Configure a GitHub token](workflows/authentication.md#github-cli).
@y
GitHub access is optional. To let the agent work with repositories using
your authenticated GitHub CLI, see [Configure a GitHub token](workflows/authentication.md#github-cli).
@z

@x
In an interactive terminal, the CLI prompts you to choose a preset if the
global network policy hasn't been initialized. Select **Balanced** to permit traffic to common development
services while blocking other destinations unless you approve them. If a policy
is already configured, the CLI uses it without prompting.
@y
In an interactive terminal, the CLI prompts you to choose a preset if the
global network policy hasn't been initialized. Select **Balanced** to permit traffic to common development
services while blocking other destinations unless you approve them. If a policy
is already configured, the CLI uses it without prompting.
@z

@x
To initialize the policy without an interactive prompt, run
`sbx policy init balanced` before `sbx run`. See
[Start from a preset](../ai-governance/local/_index.md#start-from-a-preset) for the
available presets and how to change an existing policy.
@y
To initialize the policy without an interactive prompt, run
`sbx policy init balanced` before `sbx run`. See
[Start from a preset](../ai-governance/local/_index.md#start-from-a-preset) for the
available presets and how to change an existing policy.
@z

@x
See [Choose a model source](/manuals/sandboxes/models.md) for
Docker AI Models support and [Agents](agents/) for agent-specific setup.
@y
See [Choose a model source](/manuals/sandboxes/models.md) for
Docker AI Models support and [Agents](agents/) for agent-specific setup.
@z

@x
The first run takes a little longer while the CLI downloads the agent
image. When Claude Code opens, you can ask the agent to work on your
project, for example by running your test suite.
@y
The first run takes a little longer while the CLI downloads the agent
image. When Claude Code opens, you can ask the agent to work on your
project, for example by running your test suite.
@z

@x
## See what the agent can touch
@y
## See what the agent can touch
@z

@x
From another terminal, list your sandboxes:
@y
From another terminal, list your sandboxes:
@z

@x
```console
$ sbx ls
SANDBOX      AGENT    STATUS      PORTS   WORKSPACE      CREATED
my-sandbox   claude   ● running           ~/my-project   2m
```
@y
```console
$ sbx ls
SANDBOX      AGENT    STATUS      PORTS   WORKSPACE      CREATED
my-sandbox   claude   ● running           ~/my-project   2m
```
@z

@x
The `WORKSPACE` column shows the project directory you shared when you
launched the agent. By default, `sbx run` mounts the current directory
read-write. The agent and your editor see the same files. In a Git
repository, you can review the agent's edits to tracked files with
`git diff`.
@y
The `WORKSPACE` column shows the project directory you shared when you
launched the agent. By default, `sbx run` mounts the current directory
read-write. The agent and your editor see the same files. In a Git
repository, you can review the agent's edits to tracked files with
`git diff`.
@z

@x
See [Default security posture](/manuals/sandboxes/security/defaults.md)
for other resources available to the agent.
@y
See [Default security posture](/manuals/sandboxes/security/defaults.md)
for other resources available to the agent.
@z

@x
The sandbox runs in a lightweight virtual machine (microVM):
@y
The sandbox runs in a lightweight virtual machine (microVM):
@z

@x
- The agent has its own filesystem, Docker daemon, and network.
- Packages it installs, images it pulls, and containers it starts stay inside
  the sandbox. Removing the sandbox discards them.
@y
- The agent has its own filesystem, Docker daemon, and network.
- Packages it installs, images it pulls, and containers it starts stay inside
  the sandbox. Removing the sandbox discards them.
@z

@x
If you'd rather the agent not touch your working tree at all — for example,
when running several agents on one repository — use
[clone mode](usage.md#clone-mode), which gives it a private clone instead.
@y
If you'd rather the agent not touch your working tree at all — for example,
when running several agents on one repository — use
[clone mode](usage.md#clone-mode), which gives it a private clone instead.
@z

@x
## Control what the agent can reach
@y
## Control what the agent can reach
@z

@x
Isolation isn't only about the filesystem. You also control what the sandbox
can reach on the network. You can inspect or adjust the active policy at any
time.
@y
Isolation isn't only about the filesystem. You also control what the sandbox
can reach on the network. You can inspect or adjust the active policy at any
time.
@z

@x
Check which rules are in effect:
@y
Check which rules are in effect:
@z

@x
```console
$ sbx policy ls
```
@y
```console
$ sbx policy ls
```
@z

@x
To allow a specific host:
@y
To allow a specific host:
@z

@x
```console
$ sbx policy allow network registry.npmjs.org
```
@y
```console
$ sbx policy allow network registry.npmjs.org
```
@z

@x
With Balanced, common development services are permitted by default. With
Locked Down, destinations need an allow rule from you or a kit. Built-in agent
kits can add rules for their model providers. See
[local policy](../ai-governance/local/_index.md) for the full rule set
and how to customize it.
@y
With Balanced, common development services are permitted by default. With
Locked Down, destinations need an allow rule from you or a kit. Built-in agent
kits can add rules for their model providers. See
[local policy](../ai-governance/local/_index.md) for the full rule set
and how to customize it.
@z

@x
## Clean up
@y
## Clean up
@z

@x
Sandboxes persist after the agent exits, so you can stop one and pick up where
you left off later:
@y
Sandboxes persist after the agent exits, so you can stop one and pick up where
you left off later:
@z

@x
```console
$ sbx stop my-sandbox
```
@y
```console
$ sbx stop my-sandbox
```
@z

@x
Installed packages, Docker images, and configuration changes are preserved
across restarts. When you're done with a sandbox, remove it to reclaim disk
space:
@y
Installed packages, Docker images, and configuration changes are preserved
across restarts. When you're done with a sandbox, remove it to reclaim disk
space:
@z

@x
```console
$ sbx rm my-sandbox
```
@y
```console
$ sbx rm my-sandbox
```
@z

@x
Removing the sandbox deletes its installed packages and Docker images.
Changes to the project directory you shared stay on your computer.
@y
Removing the sandbox deletes its installed packages and Docker images.
Changes to the project directory you shared stay on your computer.
@z

@x
## What's next
@y
## What's next
@z

@x
Run `sbx` with no arguments to open the interactive dashboard: a live view of
every sandbox where you can attach to agents, open shells, and manage network
rules from one place.
@y
Run `sbx` with no arguments to open the interactive dashboard: a live view of
every sandbox where you can attach to agents, open shells, and manage network
rules from one place.
@z

@x
![The interactive dashboard showing sandbox status, resource usage, and network governance controls.](images/sbx-dashboard.png)
@y
![The interactive dashboard showing sandbox status, resource usage, and network governance controls.](images/sbx-dashboard.png)
@z

@x
Then explore:
@y
Then explore:
@z

@x
- [Usage guide](usage.md) — basic commands, reconnecting, workspaces, and port
  publishing.
- [Workflow patterns](workflows/) — Git strategies, local services, CI, and
  authenticated tools.
- [Sandbox environment files](configuration/environment-files.md) — declare and share
  repeatable local sandbox configurations with `sbxenv.yaml`.
- [Customize with kits](/manuals/sandboxes/kits/_index.md) — package an agent, its tools, and its
  network rules into a reusable definition you launch with a single flag.
- [Agents](agents/) — the full list of supported agents and how to configure
  each one.
- [Sandbox governance](../ai-governance/) — centrally manage network, filesystem, and MCP
  policies across a team.
@y
- [Usage guide](usage.md) — basic commands, reconnecting, workspaces, and port
  publishing.
- [Workflow patterns](workflows/) — Git strategies, local services, CI, and
  authenticated tools.
- [Sandbox environment files](configuration/environment-files.md) — declare and share
  repeatable local sandbox configurations with `sbxenv.yaml`.
- [Customize with kits](/manuals/sandboxes/kits/_index.md) — package an agent, its tools, and its
  network rules into a reusable definition you launch with a single flag.
- [Agents](agents/) — the full list of supported agents and how to configure
  each one.
- [Sandbox governance](../ai-governance/) — centrally manage network, filesystem, and MCP
  policies across a team.
@z
