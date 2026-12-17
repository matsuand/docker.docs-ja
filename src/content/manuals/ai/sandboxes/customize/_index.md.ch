%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Kits
description: Use sandbox kits and share environments as kit sets composed from workloads and mixins.
keywords: sandboxes, sbx, kits, v3, workloads, mixins
@y
title: Kits
description: Use sandbox kits and share environments as kit sets composed from workloads and mixins.
keywords: sandboxes, sbx, kits, v3, workloads, mixins
@z

@x
linkTitle: Kits
@y
linkTitle: Kits
@z

@x
{{< summary-bar feature_name="Docker Sandboxes sbx" >}}
@y
{{< summary-bar feature_name="Docker Sandboxes sbx" >}}
@z

@x
Kits let you shape a sandbox around the way you work. Use a custom base image,
add the tools your project needs, and give your agent instructions for using
them. You also control which services the sandbox can access, how it
authenticates, and what runs when the sandbox starts.
@y
Kits let you shape a sandbox around the way you work. Use a custom base image,
add the tools your project needs, and give your agent instructions for using
them. You also control which services the sandbox can access, how it
authenticates, and what runs when the sandbox starts.
@z

@x
A kit can define the whole environment or add something to an existing one,
such as a toolchain or your team's shared configuration. Package those choices
once, then reuse them across projects and share them with your team.
@y
A kit can define the whole environment or add something to an existing one,
such as a toolchain or your team's shared configuration. Package those choices
once, then reuse them across projects and share them with your team.
@z

@x
Browse [sandbox kits from verified publishers](https://hub.docker.com/search?type=sbx_kit&badges=verified_publisher)
on Docker Hub to find kits to use in your sandbox.
@y
Browse [sandbox kits from verified publishers](https://hub.docker.com/search?type=sbx_kit&badges=verified_publisher)
on Docker Hub to find kits to use in your sandbox.
@z

@x
To keep the configuration for a sandbox in an editable, shareable file, use a
[sandbox environment file](/manuals/ai/sandboxes/configuration/environment-files.md).
It selects kits alongside workspace paths, resources, credentials, and lifecycle
commands. Keep a tool's requirements in its kit so they follow the tool across
environments. Use the environment file for the choices involved in setting up
your sandbox.
@y
To keep the configuration for a sandbox in an editable, shareable file, use a
[sandbox environment file](/manuals/ai/sandboxes/configuration/environment-files.md).
It selects kits alongside workspace paths, resources, credentials, and lifecycle
commands. Keep a tool's requirements in its kit so they follow the tool across
environments. Use the environment file for the choices involved in setting up
your sandbox.
@z

@x
Docker recommends v3 kits. This section covers v3. For the deprecated v2
format, see [Kits v2](/manuals/ai/sandboxes/customize/kits-v2.md).
@y
Docker recommends v3 kits. This section covers v3. For the deprecated v2
format, see [Kits v2](/manuals/ai/sandboxes/customize/kits-v2.md).
@z

@x
## What is a kit?
@y
## What is a kit?
@z

@x
A kit packages software and configuration for a sandbox. A YAML file, called
its descriptor, tells Docker Sandboxes what the kit needs: network access,
credentials, setup commands, or instructions for the agent. You publish the
kit as a container image containing its files and descriptor.
@y
A kit packages software and configuration for a sandbox. A YAML file, called
its descriptor, tells Docker Sandboxes what the kit needs: network access,
credentials, setup commands, or instructions for the agent. You publish the
kit as a container image containing its files and descriptor.
@z

@x
You identify a published kit by its container image reference, such as
`docker.io/sbx/claude:2.1.267`. When you use the kit, `sbx`
prepares its files and applies its settings. You can use one kit for a
complete environment or combine kits that contribute different parts.
@y
You identify a published kit by its container image reference, such as
`docker.io/sbx/claude:2.1.267`. When you use the kit, `sbx`
prepares its files and applies its settings. You can use one kit for a
complete environment or combine kits that contribute different parts.
@z

@x
## What kits can do
@y
## What kits can do
@z

@x
Use kits to:
@y
Use kits to:
@z

@x
- Package a custom agent, or configure an existing agent for your team's
  projects.
- Include the tools the agent needs, such as linters, language runtimes,
  test runners, and compilers.
- Share linter rules, editor settings, helper scripts, and reference material.
  Give the agent instructions and skills for using them.
- Connect the agent to services through network rules and credentials,
  including internal APIs and private package registries.
- Initialize each sandbox and run supporting services when it starts, such
  as a development server for previewing the agent's work.
@y
- Package a custom agent, or configure an existing agent for your team's
  projects.
- Include the tools the agent needs, such as linters, language runtimes,
  test runners, and compilers.
- Share linter rules, editor settings, helper scripts, and reference material.
  Give the agent instructions and skills for using them.
- Connect the agent to services through network rules and credentials,
  including internal APIs and private package registries.
- Initialize each sandbox and run supporting services when it starts, such
  as a development server for previewing the agent's work.
@z

@x
## Workloads and mixins
@y
## Workloads and mixins
@z

@x
Kits have two roles in a sandbox: a workload supplies the base environment
and launch command, and mixins add tools or behavior to it.
@y
Kits have two roles in a sandbox: a workload supplies the base environment
and launch command, and mixins add tools or behavior to it.
@z

@x
| Kind | What it supplies | How you use it |
| --- | --- | --- |
| `workload` | The environment and command to run, such as an agent or a shell | Pass it to `sbx run` or `sbx create` |
| `mixin` | Additional tools, configuration, or runtime behavior | Add it with `--kit` |
@y
| Kind | What it supplies | How you use it |
| --- | --- | --- |
| `workload` | The environment and command to run, such as an agent or a shell | Pass it to `sbx run` or `sbx create` |
| `mixin` | Additional tools, configuration, or runtime behavior | Add it with `--kit` |
@z

@x
For example, this command runs a workload with a mixin:
@y
For example, this command runs a workload with a mixin:
@z

% snip command...

@x
The Claude Code workload starts the agent, and the Playwright mixin adds
browser-testing tools.
@y
The Claude Code workload starts the agent, and the Playwright mixin adds
browser-testing tools.
@z

@x
## Kit sets
@y
## Kit sets
@z

@x
A kit set combines kits into a single kit that you can publish and reuse.
Use it to package a workload with the mixins you need, so you and your team
can run the environment from one reference.
@y
A kit set combines kits into a single kit that you can publish and reuse.
Use it to package a workload with the mixins you need, so you and your team
can run the environment from one reference.
@z

@x
The set specifies which kits and versions to combine. It can also add setup
commands, agent instructions, network access, and other settings for the
combined environment.
@y
The set specifies which kits and versions to combine. It can also add setup
commands, agent instructions, network access, and other settings for the
combined environment.
@z

@x
If the set includes a workload, you run the published kit with `sbx run`.
If it contains only mixins, you add it to a workload with `--kit`.
@y
If the set includes a workload, you run the published kit with `sbx run`.
If it contains only mixins, you add it to a workload with `--kit`.
@z

@x
An environment file can select individual kits or a published set. Choose a set
when you want one published reference with a fixed list of components. The set
records their image digests when you build it.
@y
An environment file can select individual kits or a published set. Choose a set
when you want one published reference with a fixed list of components. The set
records their image digests when you build it.
@z

@x
See [Use kits](/manuals/ai/sandboxes/customize/use-kits.md) for how to run kits
and add mixins. To customize and publish your own combination, see
[Compose a kit set](/manuals/ai/sandboxes/customize/author/kit-sets.md).
@y
See [Use kits](/manuals/ai/sandboxes/customize/use-kits.md) for how to run kits
and add mixins. To customize and publish your own combination, see
[Compose a kit set](/manuals/ai/sandboxes/customize/author/kit-sets.md).
@z

@x
## Version compatibility
@y
## Version compatibility
@z

@x
V3 requires `sbx` v0.45 or later. Every kit in a v3 sandbox must use v3:
select a v3 workload and add only v3 mixins.
@y
V3 requires `sbx` v0.45 or later. Every kit in a v3 sandbox must use v3:
select a v3 workload and add only v3 mixins.
@z

@x
Built-in agent names such as `claude` and `codex` select v3 kits. Add v3
mixins directly, for example with `sbx run claude --kit ./some-v3-mixin`.
V1 and v2 kits cannot be combined with v3 kits.
@y
Built-in agent names such as `claude` and `codex` select v3 kits. Add v3
mixins directly, for example with `sbx run claude --kit ./some-v3-mixin`.
V1 and v2 kits cannot be combined with v3 kits.
@z

@x
A kit's capabilities can require a later release or a local sandbox. See
[Kit capability support](/manuals/ai/sandboxes/customize/author/capabilities.md)
for details. The v1 and v2 formats are deprecated and no longer maintained.
@y
A kit's capabilities can require a later release or a local sandbox. See
[Kit capability support](/manuals/ai/sandboxes/customize/author/capabilities.md)
for details. The v1 and v2 formats are deprecated and no longer maintained.
@z

@x
## Choose your next step
@y
## Choose your next step
@z

@x
- [Use kits](/manuals/ai/sandboxes/customize/use-kits.md) to run a published environment or combine
  a workload with mixins.
- [Author kits](/manuals/ai/sandboxes/customize/author/_index.md) to build an agent environment,
  package a tool, or combine kits into a set to share with your team.
- Explore the [sandbox-kit-spec repository](https://github.com/docker/sandbox-kit-spec)
  for the authoritative v3 specification, build frontend, and examples.
@y
- [Use kits](/manuals/ai/sandboxes/customize/use-kits.md) to run a published environment or combine
  a workload with mixins.
- [Author kits](/manuals/ai/sandboxes/customize/author/_index.md) to build an agent environment,
  package a tool, or combine kits into a set to share with your team.
- Explore the [sandbox-kit-spec repository](https://github.com/docker/sandbox-kit-spec)
  for the authoritative v3 specification, build frontend, and examples.
@z

@x
To save an environment you've configured inside a sandbox,
see [Save a sandbox as a template](/manuals/ai/sandboxes/usage.md#saving-a-sandbox-as-a-template).
@y
To save an environment you've configured inside a sandbox,
see [Save a sandbox as a template](/manuals/ai/sandboxes/usage.md#saving-a-sandbox-as-a-template).
@z
