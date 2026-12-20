%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Kits
description: Use kits to run a coding agent with your project's tools and settings, and share that configuration with your team.
keywords: sandboxes, sbx, kits, v3, workloads, mixins
@y
title: Kits
description: Use kits to run a coding agent with your project's tools and settings, and share that configuration with your team.
keywords: sandboxes, sbx, kits, v3, workloads, mixins
@z

@x
linkTitle: Kits
@y
linkTitle: Kits
@z

@x
When you choose Codex for a sandbox, Docker uses the Codex kit to set up and
start the agent. If you usually install other tools or copy in project
instructions before you start working, you can put those in a kit too and
reuse them across sandboxes.
@y
When you choose Codex for a sandbox, Docker uses the Codex kit to set up and
start the agent. If you usually install other tools or copy in project
instructions before you start working, you can put those in a kit too and
reuse them across sandboxes.
@z

@x
## Workloads and mixins
@y
## Workloads and mixins
@z

@x
The Codex kit is a *workload kit*. A sandbox runs one workload, which
provides the base filesystem and the command to start an agent or shell.
@y
The Codex kit is a *workload kit*. A sandbox runs one workload, which
provides the base filesystem and the command to start an agent or shell.
@z

@x
To run browser tests with Codex, you can add the Playwright *mixin*.
The mixin installs the browser and test tools alongside Codex. You can
combine several mixins with the same workload.
@y
To run browser tests with Codex, you can add the Playwright *mixin*.
The mixin installs the browser and test tools alongside Codex. You can
combine several mixins with the same workload.
@z

@x
The [quickstart](../get-started.md) uses a mixin for Docker AI Models.
In `sbx run --kit docker/inference codex`,
`codex` starts the agent and `docker/inference` configures its model provider.
@y
The [quickstart](../get-started.md) uses a mixin for Docker AI Models.
In `sbx run --kit docker/inference codex`,
`codex` starts the agent and `docker/inference` configures its model provider.
@z

@x
## What kits can do
@y
## What kits can do
@z

@x
You can package your own agent in a kit or customize the environment for
an existing agent. A kit can install a language runtime, start a development
server, or include files such as your project's linter settings and agent
instructions.
@y
You can package your own agent in a kit or customize the environment for
an existing agent. A kit can install a language runtime, start a development
server, or include files such as your project's linter settings and agent
instructions.
@z

@x
If your package manager needs access to a private registry, the kit can
declare the registry host and the credential to use. You supply the
[credential as a service secret](../credentials/_index.md#choose-a-secret-for-an-api), and the sandbox's
[network policy](../network-access.md) determines whether
the connection is allowed. A published kit packages these declarations with
the software in a container image.
@y
If your package manager needs access to a private registry, the kit can
declare the registry host and the credential to use. You supply the
[credential as a service secret](../credentials/_index.md#choose-a-secret-for-an-api), and the sandbox's
[network policy](../network-access.md) determines whether
the connection is allowed. A published kit packages these declarations with
the software in a container image.
@z

@x
## Kit sets
@y
## Kit sets
@z

@x
To share your Codex and Playwright setup, you can publish the two kits as
a *kit set*. Your teammates can then select the set by name. The set
specifies which versions to combine and can include setup commands, agent
instructions, and network rules.
@y
To share your Codex and Playwright setup, you can publish the two kits as
a *kit set*. Your teammates can then select the set by name. The set
specifies which versions to combine and can include setup commands, agent
instructions, and network rules.
@z

@x
A set that includes a workload can launch a sandbox. A set of mixins adds
capabilities to a workload. In the web console, select a single published
workload or workload set. To share an agent with extra tools through the
console, [compose a kit set](author/kit-sets.md) before publishing it.
@y
A set that includes a workload can launch a sandbox. A set of mixins adds
capabilities to a workload. In the web console, select a single published
workload or workload set. To share an agent with extra tools through the
console, [compose a kit set](author/kit-sets.md) before publishing it.
@z

@x
An [environment file](/manuals/sandboxes-cli/configuration/environment-files.md)
can select a kit or set alongside workspace paths, resources, and lifecycle
commands.
@y
An [environment file](/manuals/sandboxes-cli/configuration/environment-files.md)
can select a kit or set alongside workspace paths, resources, and lifecycle
commands.
@z

@x
Some kits depend on tools provided by other kits. Include a kit that
supplies each required tool. For details, see
[How kits fit together](author/_index.md#how-kits-fit-together).
@y
Some kits depend on tools provided by other kits. Include a kit that
supplies each required tool. For details, see
[How kits fit together](author/_index.md#how-kits-fit-together).
@z

@x
## Version compatibility
@y
## Version compatibility
@z

@x
Docker recommends v3 for kit authors. To run v3 kits with the CLI, use
`sbx` v0.45 or later. Built-in CLI names such as `claude` and `codex`
select v3 workloads. Pair them with v3 mixins. The v1 and v2 formats are
deprecated and no longer maintained. You can't combine v1 or v2 kits with
v3 kits.
@y
Docker recommends v3 for kit authors. To run v3 kits with the CLI, use
`sbx` v0.45 or later. Built-in CLI names such as `claude` and `codex`
select v3 workloads. Pair them with v3 mixins. The v1 and v2 formats are
deprecated and no longer maintained. You can't combine v1 or v2 kits with
v3 kits.
@z

@x
A kit's capabilities can require a later release or a local sandbox. See
[Kit capability support](/manuals/sandboxes/kits/author/capabilities.md)
for details. For existing v2 kits, see [Kits v2](kits-v2.md).
@y
A kit's capabilities can require a later release or a local sandbox. See
[Kit capability support](/manuals/sandboxes/kits/author/capabilities.md)
for details. For existing v2 kits, see [Kits v2](kits-v2.md).
@z

@x
## Choose your next step
@y
## Choose your next step
@z

@x
- [Run a kit with the CLI](/manuals/sandboxes-cli/use-kits.md) using a built-in name or a kit reference.
- [Launch a kit in the web console](/manuals/sandboxes-web/kits.md) from the catalog or a public workload reference.
- Browse [kits from verified publishers on Docker Hub](https://hub.docker.com/search?type=sbx_kit&badges=verified_publisher).
- [Author kits](/manuals/sandboxes/kits/author/_index.md) to build an agent environment,
  package a tool, or combine kits into a set to share with your team.
- Explore the [sandbox-kit-spec repository](https://github.com/docker/sandbox-kit-spec)
  for the authoritative v3 specification, build frontend, and examples.
@y
- [Run a kit with the CLI](/manuals/sandboxes-cli/use-kits.md) using a built-in name or a kit reference.
- [Launch a kit in the web console](/manuals/sandboxes-web/kits.md) from the catalog or a public workload reference.
- Browse [kits from verified publishers on Docker Hub](https://hub.docker.com/search?type=sbx_kit&badges=verified_publisher).
- [Author kits](/manuals/sandboxes/kits/author/_index.md) to build an agent environment,
  package a tool, or combine kits into a set to share with your team.
- Explore the [sandbox-kit-spec repository](https://github.com/docker/sandbox-kit-spec)
  for the authoritative v3 specification, build frontend, and examples.
@z

@x
To save an environment you've configured inside a sandbox,
see [Save a sandbox as a template](/manuals/sandboxes-cli/usage.md#saving-a-sandbox-as-a-template).
@y
To save an environment you've configured inside a sandbox,
see [Save a sandbox as a template](/manuals/sandboxes-cli/usage.md#saving-a-sandbox-as-a-template).
@z
