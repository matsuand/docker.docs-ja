%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
---
title: Launch a coding agent with the CLI
linkTitle: Launch an agent
weight: 15
description: Launch a local or cloud sandbox and choose how your agent accesses models.
keywords: docker sandboxes, agents, cloud, local
---
@y
---
title: Launch a coding agent with the CLI
linkTitle: Launch an agent
weight: 15
description: Launch a local or cloud sandbox and choose how your agent accesses models.
keywords: docker sandboxes, agents, cloud, local
---
@z

@x
[Install the CLI](install.md) and sign in with `sbx login`. To run a cloud
sandbox, use a Docker account with a [cloud sandbox subscription](cloud/_index.md#prerequisites).
To run a shell, see [Shell sandboxes](agents/shell.md).
@y
[Install the CLI](install.md) and sign in with `sbx login`. To run a cloud
sandbox, use a Docker account with a [cloud sandbox subscription](cloud/_index.md#prerequisites).
To run a shell, see [Shell sandboxes](agents/shell.md).
@z

@x
## Choose a model source
@y
## Choose a model source
@z

@x
These examples use Claude Code. Choose an unused sandbox name so the CLI
creates a sandbox with the settings you select.
@y
These examples use Claude Code. Choose an unused sandbox name so the CLI
creates a sandbox with the settings you select.
@z

@x
For local runs, open a directory you're comfortable sharing. The agent
can read, edit, and delete files in that [workspace](/manuals/sandboxes/workspaces.md).
If prompted for a network policy, choose [Balanced](/manuals/sandboxes/network-access.md#starting-policies)
to permit common development services.
@y
For local runs, open a directory you're comfortable sharing. The agent
can read, edit, and delete files in that [workspace](/manuals/sandboxes/workspaces.md).
If prompted for a network policy, choose [Balanced](/manuals/sandboxes/network-access.md#starting-policies)
to permit common development services.
@z

@x
The cloud examples use [pay-as-you-go compute](cloud/usage.md#choose-resources-and-platform)
on either plan. To use Docker AI Models with the sandbox included in sbx +,
[launch from the web console](/manuals/sandboxes/get-started.md#use-your-included-sandbox).
@y
The cloud examples use [pay-as-you-go compute](cloud/usage.md#choose-resources-and-platform)
on either plan. To use Docker AI Models with the sandbox included in sbx +,
[launch from the web console](/manuals/sandboxes/get-started.md#use-your-included-sandbox).
@z

@x
### Use Docker inference
@y
### Use Docker inference
@z

@x
Sign in with the Docker account that has your
[prepaid inference balance](/manuals/subscription-billing/plans/docker-sandboxes.md#check-your-balance-and-bill) and add
`docker/inference` when you create the sandbox. The kit
configures the agent and selects a model.
@y
Sign in with the Docker account that has your
[prepaid inference balance](/manuals/subscription-billing/plans/docker-sandboxes.md#check-your-balance-and-bill) and add
`docker/inference` when you create the sandbox. The kit
configures the agent and selects a model.
@z

@x
#### Local sandbox
@y
#### Local sandbox
@z

@x
```console
$ sbx run --name my-sandbox --kit docker/inference claude
```
@y
```console
$ sbx run --name my-sandbox --kit docker/inference claude
```
@z

@x
#### Cloud sandbox
@y
#### Cloud sandbox
@z

@x
```console
$ sbx --cloud run --name first-cloud --kit docker/inference claude
```
@y
```console
$ sbx --cloud run --name first-cloud --kit docker/inference claude
```
@z

@x
To start a different agent, replace `claude` in either command with
`codex`, `opencode`, or `sbx/hermes-agent`.
@y
To start a different agent, replace `claude` in either command with
`codex`, `opencode`, or `sbx/hermes-agent`.
@z

@x
Use the agent's model selector to switch to another model in the Docker AI Models catalog.
@y
Use the agent's model selector to switch to another model in the Docker AI Models catalog.
@z

@x
### Use your own provider
@y
### Use your own provider
@z

@x
To use Claude Code locally with a supported Claude subscription, start the
sandbox and enter `/login` in the agent:
@y
To use Claude Code locally with a supported Claude subscription, start the
sandbox and enter `/login` in the agent:
@z

@x
```console
$ sbx run --name my-sandbox claude
```
@y
```console
$ sbx run --name my-sandbox claude
```
@z

@x
To use an Anthropic API key, run `sbx secret set anthropic` before launching
that local sandbox. For a cloud sandbox, set the key in the cloud secret store
and launch with the same target:
@y
To use an Anthropic API key, run `sbx secret set anthropic` before launching
that local sandbox. For a cloud sandbox, set the key in the cloud secret store
and launch with the same target:
@z

@x
```console
$ sbx --cloud secret set anthropic
$ sbx --cloud run --name first-cloud claude
```
@y
```console
$ sbx --cloud secret set anthropic
$ sbx --cloud run --name first-cloud claude
```
@z

@x
For another agent, see its [authentication instructions](agents/_index.md).
@y
For another agent, see its [authentication instructions](agents/_index.md).
@z

@x
## After launch
@y
## After launch
@z

@x
For a local sandbox, [inspect the workspace and network rules](get-started.md#see-what-the-agent-can-touch).
For a cloud sandbox, [copy in your files](cloud/usage.md#transfer-files) and
[stop the sandbox](cloud/usage.md#stop-or-remove-a-sandbox) when you're
finished. Disconnecting leaves the sandbox running and compute charges continue.
@y
For a local sandbox, [inspect the workspace and network rules](get-started.md#see-what-the-agent-can-touch).
For a cloud sandbox, [copy in your files](cloud/usage.md#transfer-files) and
[stop the sandbox](cloud/usage.md#stop-or-remove-a-sandbox) when you're
finished. Disconnecting leaves the sandbox running and compute charges continue.
@z
