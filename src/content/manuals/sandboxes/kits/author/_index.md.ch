%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Author kits
description: Build and share sandbox environments with kits. Choose a tutorial, organize your source files, and decide what happens during build and setup.
keywords: sandboxes, sbx, kits, v3, workloads, mixins
@y
title: Author kits
description: Build and share sandbox environments with kits. Choose a tutorial, organize your source files, and decide what happens during build and setup.
keywords: sandboxes, sbx, kits, v3, workloads, mixins
@z

@x
{{< summary-bar feature_name="Docker Sandboxes sbx" >}}
@y
{{< summary-bar feature_name="Docker Sandboxes sbx" >}}
@z

@x
Build a kit to give your team a repeatable sandbox environment. You can
package an agent, add a tool to use with different agents, or combine existing
kits into one kit your team can run.
@y
Build a kit to give your team a repeatable sandbox environment. You can
package an agent, add a tool to use with different agents, or combine existing
kits into one kit your team can run.
@z

@x
> [!NOTE]
> Select a v3 workload and v3 mixins together.
> Built-in shortcuts such as `claude` and `codex` use v3 and accept v3 mixins.
> See [Version compatibility](/manuals/sandboxes/kits/_index.md#version-compatibility).
@y
> [!NOTE]
> Select a v3 workload and v3 mixins together.
> Built-in shortcuts such as `claude` and `codex` use v3 and accept v3 mixins.
> See [Version compatibility](/manuals/sandboxes/kits/_index.md#version-compatibility).
@z

@x
## Choose what to author
@y
## Choose what to author
@z

@x
- [Compose a kit set](/manuals/sandboxes/kits/author/kit-sets.md) to combine
  kits you've published or chosen from a registry. A set can also add network
  access, setup commands, and agent instructions, and let users choose settings
  such as which model to use.
- [Build a tool mixin](/manuals/sandboxes/kits/author/tool-mixins.md) to
  package a reusable tool with its network access and credentials.
- [Build an agent workload](/manuals/sandboxes/kits/author/build-an-agent.md)
  to control the base environment, agent installation, and launch command.
  You can also [use an existing agent image](/manuals/sandboxes/kits/author/base-images.md#use-an-image-in-a-v3-workload).
- [Debug a kit](/manuals/sandboxes/kits/author/debug.md) when one of its
  install or startup commands fails. Read the progress output and the logs
  inside the sandbox.
@y
- [Compose a kit set](/manuals/sandboxes/kits/author/kit-sets.md) to combine
  kits you've published or chosen from a registry. A set can also add network
  access, setup commands, and agent instructions, and let users choose settings
  such as which model to use.
- [Build a tool mixin](/manuals/sandboxes/kits/author/tool-mixins.md) to
  package a reusable tool with its network access and credentials.
- [Build an agent workload](/manuals/sandboxes/kits/author/build-an-agent.md)
  to control the base environment, agent installation, and launch command.
  You can also [use an existing agent image](/manuals/sandboxes/kits/author/base-images.md#use-an-image-in-a-v3-workload).
- [Debug a kit](/manuals/sandboxes/kits/author/debug.md) when one of its
  install or startup commands fails. Read the progress output and the logs
  inside the sandbox.
@z

@x
For complete kits you can study and adapt, see
[Kit examples](https://github.com/docker/sandbox-kit-spec/tree/main/examples)
in the Docker Sandbox Kit Specification repository.
@y
For complete kits you can study and adapt, see
[Kit examples](https://github.com/docker/sandbox-kit-spec/tree/main/examples)
in the Docker Sandbox Kit Specification repository.
@z

@x
## Directory and build layout
@y
## Directory and build layout
@z

@x
Keep each kit's source in its own directory. A [kit set](kit-sets.md)
only needs a YAML descriptor listing its components. When you build a
workload or mixin with a separate Dockerfile, start with these two files:
@y
Keep each kit's source in its own directory. A [kit set](kit-sets.md)
only needs a YAML descriptor listing its components. When you build a
workload or mixin with a separate Dockerfile, start with these two files:
@z

@x
- A YAML descriptor identifies the kit as a workload or mixin and
  declares its settings and requirements.
- A Dockerfile installs software and copies files into the image.
@y
- A YAML descriptor identifies the kit as a workload or mixin and
  declares its settings and requirements.
- A Dockerfile installs software and copies files into the image.
@z

@x
Use the kit's name for the directory and descriptor. If the kit has a
Dockerfile, use the same filename stem as the descriptor: `my-kit.yaml`
pairs with `my-kit.dockerfile`.
@y
Use the kit's name for the directory and descriptor. If the kit has a
Dockerfile, use the same filename stem as the descriptor: `my-kit.yaml`
pairs with `my-kit.dockerfile`.
@z

@x
For example:
@y
For example:
@z

@x
```text
my-kit/
├── my-kit.yaml
├── my-kit.dockerfile
├── context.md
└── files/
    └── settings.json
```
@y
```text
my-kit/
├── my-kit.yaml
├── my-kit.dockerfile
├── context.md
└── files/
    └── settings.json
```
@z

@x
Organize supporting files in whatever way suits your kit. This example keeps
agent instructions in `context.md` and configuration files under `files/`.
@y
Organize supporting files in whatever way suits your kit. This example keeps
agent instructions in `context.md` and configuration files under `files/`.
@z

@x
### How the files work together
@y
### How the files work together
@z

@x
The Dockerfile defines what goes into the image, such as installed tools
and configuration files. For a workload, it also sets the command to launch.
The YAML descriptor defines the kit's settings and requirements, such as
network access, credentials, and agent instructions.
@y
The Dockerfile defines what goes into the image, such as installed tools
and configuration files. For a workload, it also sets the command to launch.
The YAML descriptor defines the kit's settings and requirements, such as
network access, credentials, and agent instructions.
@z

@x
The descriptor starts with a syntax declaration:
@y
The descriptor starts with a syntax declaration:
@z

@x
```yaml
# syntax=docker/sandbox-kit:3
```
@y
```yaml
# syntax=docker/sandbox-kit:3
```
@z

@x
This selects the kit build frontend, which reads the descriptor and its
matching Dockerfile. The build produces a container image containing the
software, supporting files, and validated descriptor.
@y
This selects the kit build frontend, which reads the descriptor and its
matching Dockerfile. The build produces a container image containing the
software, supporting files, and validated descriptor.
@z

@x
### Build and use the kit
@y
### Build and use the kit
@z

@x
When building with Docker Buildx, pass the YAML descriptor to `-f` and
the source directory as the build context:
@y
When building with Docker Buildx, pass the YAML descriptor to `-f` and
the source directory as the build context:
@z

@x
```console
$ docker buildx build -f my-kit/my-kit.yaml -t my-kit:dev my-kit/
```
@y
```console
$ docker buildx build -f my-kit/my-kit.yaml -t my-kit:dev my-kit/
```
@z

@x
When you pass a local kit directory to `sbx`, the CLI builds the kit
during sandbox creation. After publishing the image to a registry, you can
use its image reference instead.
@y
When you pass a local kit directory to `sbx`, the CLI builds the kit
during sandbox creation. After publishing the image to a registry, you can
use its image reference instead.
@z

@x
For build options and publishing instructions, see
[Build and distribute kits](/manuals/sandboxes/kits/author/distribute.md).
@y
For build options and publishing instructions, see
[Build and distribute kits](/manuals/sandboxes/kits/author/distribute.md).
@z

@x
### Other source layouts
@y
### Other source layouts
@z

@x
The separate descriptor and Dockerfile are one way to organize a kit.
You can also write a Dockerfile inline under `build: |`, select one with
`dockerfile:`, or embed the descriptor in a Dockerfile comment.
@y
The separate descriptor and Dockerfile are one way to organize a kit.
You can also write a Dockerfile inline under `build: |`, select one with
`dockerfile:`, or embed the descriptor in a Dockerfile comment.
@z

@x
See [Authoring forms](https://github.com/docker/sandbox-kit-spec/blob/main/docs/spec/SPEC-v3.md#3-authoring-forms)
for the syntax.
@y
See [Authoring forms](https://github.com/docker/sandbox-kit-spec/blob/main/docs/spec/SPEC-v3.md#3-authoring-forms)
for the syntax.
@z

@x
## How kits fit together
@y
## How kits fit together
@z

@x
Some mixins need a tool another kit supplies. For example, a mixin whose
scripts call `gojq` can declare that dependency:
@y
Some mixins need a tool another kit supplies. For example, a mixin whose
scripts call `gojq` can declare that dependency:
@z

@x
```yaml
requires: [gojq]
```
@y
```yaml
requires: [gojq]
```
@z

@x
The [gojq mixin example](/manuals/sandboxes/kits/author/patterns.md#leave-build-tools-out-of-the-mixin)
declares the feature it provides:
@y
The [gojq mixin example](/manuals/sandboxes/kits/author/patterns.md#leave-build-tools-out-of-the-mixin)
declares the feature it provides:
@z

@x
```yaml
provides: ["gojq@0.12.17"]
```
@y
```yaml
provides: ["gojq@0.12.17"]
```
@z

@x
Include both mixins when you create the sandbox. Docker Sandboxes applies
the gojq mixin first, even if you list it second. If none of your selected
kits provides `gojq`, creation fails. You choose which kit satisfies each
dependency. A kit can also require a minimum feature version or rule out
incompatible kits.
@y
Include both mixins when you create the sandbox. Docker Sandboxes applies
the gojq mixin first, even if you list it second. If none of your selected
kits provides `gojq`, creation fails. You choose which kit satisfies each
dependency. A kit can also require a minimum feature version or rule out
incompatible kits.
@z

@x
Docker Sandboxes checks dependencies when you create a sandbox with mixins.
For a published kit set, this check happens when the publisher builds the
set. The published set records the image digest of each component.
@y
Docker Sandboxes checks dependencies when you create a sandbox with mixins.
For a published kit set, this check happens when the publisher builds the
set. The published set records the image digest of each component.
@z

@x
To declare these relationships in your own kits, see
[Composition fields](https://github.com/docker/sandbox-kit-spec/blob/main/docs/spec/SPEC-v3.md#5-provides-requires-integrates-conflicts).
@y
To declare these relationships in your own kits, see
[Composition fields](https://github.com/docker/sandbox-kit-spec/blob/main/docs/spec/SPEC-v3.md#5-provides-requires-integrates-conflicts).
@z

@x
## Capabilities
@y
## Capabilities
@z

@x
Installing a tool is often only part of the job. The tool might also need to
reach an API, authenticate with a credential, or run a setup command before
the agent starts. Describe those needs in the descriptor's `capabilities`
list. Each entry asks Docker Sandboxes to provide one of these features.
@y
Installing a tool is often only part of the job. The tool might also need to
reach an API, authenticate with a credential, or run a setup command before
the agent starts. Describe those needs in the descriptor's `capabilities`
list. Each entry asks Docker Sandboxes to provide one of these features.
@z

@x
The Dockerfile defines how to build the kit image. The capabilities in the
kit descriptor specify what Docker Sandboxes needs to do when preparing and
running the sandbox.
For example, a tool mixin can install an API client through its Dockerfile
and use a network capability to request access to that API. Building or
running the image with Docker alone doesn't apply these capability settings.
@y
The Dockerfile defines how to build the kit image. The capabilities in the
kit descriptor specify what Docker Sandboxes needs to do when preparing and
running the sandbox.
For example, a tool mixin can install an API client through its Dockerfile
and use a network capability to request access to that API. Building or
running the image with Docker alone doesn't apply these capability settings.
@z

@x
You can add capabilities to a workload, mixin, or set. Declare a tool's access
rules in the kit that supplies the tool. Those rules then apply with any
agent that uses the kit.
@y
You can add capabilities to a workload, mixin, or set. Declare a tool's access
rules in the kit that supplies the tool. Those rules then apply with any
agent that uses the kit.
@z

@x
Each capability entry identifies the feature in `type`. Capabilities that
need settings take them in `config`. For example, `com.docker.sandbox/network-policy@1`
requests network access, and its `config` lists the domains to allow.
@y
Each capability entry identifies the feature in `type`. Capabilities that
need settings take them in `config`. For example, `com.docker.sandbox/network-policy@1`
requests network access, and its `config` lists the domains to allow.
@z

@x
The `@1` identifies the capability's version. It is independent of the kit
format version and the `sbx` release. The
[upstream capability definitions](https://github.com/docker/sandbox-kit-spec/blob/main/docs/spec/SPEC-v3.md#72-well-known-types)
describe the available capabilities and their settings.
@y
The `@1` identifies the capability's version. It is independent of the kit
format version and the `sbx` release. The
[upstream capability definitions](https://github.com/docker/sandbox-kit-spec/blob/main/docs/spec/SPEC-v3.md#72-well-known-types)
describe the available capabilities and their settings.
@z

@x
See [Capability support](/manuals/sandboxes/kits/author/capabilities.md) for local and cloud availability,
minimum `sbx` versions, and Docker-specific restrictions.
@y
See [Capability support](/manuals/sandboxes/kits/author/capabilities.md) for local and cloud availability,
minimum `sbx` versions, and Docker-specific restrictions.
@z

@x
The guides here show how to use capabilities with Docker Sandboxes. For all
descriptor fields and the rules for combining kits, see the
[upstream v3 specification](https://github.com/docker/sandbox-kit-spec/blob/main/docs/spec/SPEC-v3.md).
@y
The guides here show how to use capabilities with Docker Sandboxes. For all
descriptor fields and the rules for combining kits, see the
[upstream v3 specification](https://github.com/docker/sandbox-kit-spec/blob/main/docs/spec/SPEC-v3.md).
@z

@x
## Choose when setup runs
@y
## Choose when setup runs
@z

@x
Install tools and copy static files during the image build so you can reuse
them in every sandbox. Some setup needs to wait until the sandbox exists. For
example, a mixin can bring a CA certificate, but it needs the workload's tools
to register that certificate. Use a lifecycle capability to run commands or
generate files at the right point:
@y
Install tools and copy static files during the image build so you can reuse
them in every sandbox. Some setup needs to wait until the sandbox exists. For
example, a mixin can bring a CA certificate, but it needs the workload's tools
to register that certificate. Use a lifecycle capability to run commands or
generate files at the right point:
@z

@x
| Where to put the work | When it runs in `sbx` | Example |
| --- | --- | --- |
| Dockerfile `RUN` and `COPY` | Image build | Install a tool and copy its default configuration |
| Lifecycle `install` hooks | Once during sandbox creation, before the agent launches | Register a CA or populate a mounted directory |
| Lifecycle `files` | During creation, after install hooks and before the agent launches | Generate settings from kit arguments |
| Lifecycle `startup` hooks | Every sandbox start, alongside the agent | Start a background service or refresh state after a restart |
@y
| Where to put the work | When it runs in `sbx` | Example |
| --- | --- | --- |
| Dockerfile `RUN` and `COPY` | Image build | Install a tool and copy its default configuration |
| Lifecycle `install` hooks | Once during sandbox creation, before the agent launches | Register a CA or populate a mounted directory |
| Lifecycle `files` | During creation, after install hooks and before the agent launches | Generate settings from kit arguments |
| Lifecycle `startup` hooks | Every sandbox start, alongside the agent | Start a background service or refresh state after a restart |
@z

@x
Lifecycle hooks are commands that run during sandbox creation or startup.
Make startup hooks safe to run more than once. In `sbx`, they run alongside
the agent, so the agent might start before they finish. If a command must
finish before every agent launch, put it in the workload's entrypoint instead.
@y
Lifecycle hooks are commands that run during sandbox creation or startup.
Make startup hooks safe to run more than once. In `sbx`, they run alongside
the agent, so the agent might start before they finish. If a command must
finish before every agent launch, put it in the workload's entrypoint instead.
@z

@x
### Pass environment variables to hooks
@y
### Pass environment variables to hooks
@z

@x
In `sbx`, install hooks receive a limited set of environment variables:
basic process variables, proxy settings, and certificate paths. If your command
needs another variable, name it in the hook's `env` list.
@y
In `sbx`, install hooks receive a limited set of environment variables:
basic process variables, proxy settings, and certificate paths. If your command
needs another variable, name it in the hook's `env` list.
@z

@x
For a v3 kit in a local sandbox, list each sandbox-provided identity variable
your startup hook uses in the hook's `env` field. This applies to
`WORKSPACE_DIR`, `SANDBOX_NAME`, `SANDBOX_ID`, and `IS_SANDBOX`. Startup hooks
inherit other sandbox environment variables.
@y
For a v3 kit in a local sandbox, list each sandbox-provided identity variable
your startup hook uses in the hook's `env` field. This applies to
`WORKSPACE_DIR`, `SANDBOX_NAME`, `SANDBOX_ID`, and `IS_SANDBOX`. Startup hooks
inherit other sandbox environment variables.
@z

@x
This example passes the workspace path inside the sandbox to a startup hook
that prints it.
@y
This example passes the workspace path inside the sandbox to a startup hook
that prints it.
@z

@x
```yaml
capabilities:
  - type: com.docker.sandbox/lifecycle@1
    config:
      startup:
        - command: printf '%s\n' "$WORKSPACE_DIR"
          description: Print the workspace path
          env: [WORKSPACE_DIR]
```
@y
```yaml
capabilities:
  - type: com.docker.sandbox/lifecycle@1
    config:
      startup:
        - command: printf '%s\n' "$WORKSPACE_DIR"
          description: Print the workspace path
          env: [WORKSPACE_DIR]
```
@z

@x
To see the printed path, check the [startup hook log](debug.md#find-the-logs-inside-the-sandbox).
@y
To see the printed path, check the [startup hook log](debug.md#find-the-logs-inside-the-sandbox).
@z

@x
Sandbox containers set `SBX_AGENT` to the provisioned agent's name, such
as `claude` or `codex`. For a v3 workload from a registry, the value is the
last component of the kit's repository name. For example,
`sbx run --name foo docker.io/me/my-custom-kit` sets `SBX_AGENT` to
`my-custom-kit`. The `--name` flag names the sandbox and does not change
`SBX_AGENT`.
@y
Sandbox containers set `SBX_AGENT` to the provisioned agent's name, such
as `claude` or `codex`. For a v3 workload from a registry, the value is the
last component of the kit's repository name. For example,
`sbx run --name foo docker.io/me/my-custom-kit` sets `SBX_AGENT` to
`my-custom-kit`. The `--name` flag names the sandbox and does not change
`SBX_AGENT`.
@z

@x
Use `SBX_AGENT` in hooks or scripts that need different behavior for different
agents. Add `SBX_AGENT` to an install hook's `env` list to make it available
to that hook. Startup hooks receive it without that declaration.
@y
Use `SBX_AGENT` in hooks or scripts that need different behavior for different
agents. Add `SBX_AGENT` to an install hook's `env` list to make it available
to that hook. Startup hooks receive it without that declaration.
@z

@x
See [Kit authoring patterns](/manuals/sandboxes/kits/author/patterns.md#run-setup-after-combining-kits)
for setup examples and the upstream
[lifecycle definition](https://github.com/docker/sandbox-kit-spec/blob/main/docs/spec/capabilities/com.docker.sandbox/lifecycle@1.md)
for the fields.
@y
See [Kit authoring patterns](/manuals/sandboxes/kits/author/patterns.md#run-setup-after-combining-kits)
for setup examples and the upstream
[lifecycle definition](https://github.com/docker/sandbox-kit-spec/blob/main/docs/spec/capabilities/com.docker.sandbox/lifecycle@1.md)
for the fields.
@z

@x
### Generated files
@y
### Generated files
@z

@x
In lifecycle `files` content, write `${{ kit.env.NAME }}` to insert a
container environment variable. For example, write
`${{ kit.env.WORKSPACE_DIR }}` for the workspace path. Plain `$VAR` and
`${VAR}` are written unchanged, without substituting their values. In hook
commands, use shell syntax such as `$WORKSPACE_DIR` instead.
@y
In lifecycle `files` content, write `${{ kit.env.NAME }}` to insert a
container environment variable. For example, write
`${{ kit.env.WORKSPACE_DIR }}` for the workspace path. Plain `$VAR` and
`${VAR}` are written unchanged, without substituting their values. In hook
commands, use shell syntax such as `$WORKSPACE_DIR` instead.
@z

@x
Docker Sandboxes substitutes `${{ kit.env.NAME }}` once, when it creates the
sandbox. `kit.env` reads the final container environment, independently of a
hook's `env` list.
@y
Docker Sandboxes substitutes `${{ kit.env.NAME }}` once, when it creates the
sandbox. `kit.env` reads the final container environment, independently of a
hook's `env` list.
@z

@x
## Set workload compute requirements
@y
## Set workload compute requirements
@z

@x
Set the workload's default CPU and memory allocation with the
[`resources@1` capability](https://github.com/docker/sandbox-kit-spec/blob/main/docs/spec/capabilities/com.docker.sandbox/resources@1.md)
in its descriptor. Use a whole number of CPU cores. Anyone running the kit
can override these defaults with `--cpus` and `--memory` when creating a sandbox.
@y
Set the workload's default CPU and memory allocation with the
[`resources@1` capability](https://github.com/docker/sandbox-kit-spec/blob/main/docs/spec/capabilities/com.docker.sandbox/resources@1.md)
in its descriptor. Use a whole number of CPU cores. Anyone running the kit
can override these defaults with `--cpus` and `--memory` when creating a sandbox.
@z

@x
Put these settings on the workload. `sbx` ignores resource settings on
mixins added separately, and it doesn't use the capability's `gpu` field
to select GPUs.
@y
Put these settings on the workload. `sbx` ignores resource settings on
mixins added separately, and it doesn't use the capability's `gpu` field
to select GPUs.
@z

@x
## Keep the sandbox running after sessions end
@y
## Keep the sandbox running after sessions end
@z

@x
By default, a local sandbox stops automatically shortly after its last session
disconnects. A kit that runs a service, such as a development server on a
published port, can ask the sandbox to keep running instead. Declare the
[`long-running@1` capability](https://github.com/docker/sandbox-kit-spec/blob/main/docs/spec/capabilities/com.docker.sandbox/long-running@1.md),
which takes no `config`:
@y
By default, a local sandbox stops automatically shortly after its last session
disconnects. A kit that runs a service, such as a development server on a
published port, can ask the sandbox to keep running instead. Declare the
[`long-running@1` capability](https://github.com/docker/sandbox-kit-spec/blob/main/docs/spec/capabilities/com.docker.sandbox/long-running@1.md),
which takes no `config`:
@z

@x
```yaml
capabilities:
  - type: com.docker.sandbox/long-running@1
```
@y
```yaml
capabilities:
  - type: com.docker.sandbox/long-running@1
```
@z

@x
A sandbox created with this kit behaves like one started with
[`sbx run --detach`](/manuals/sandboxes-cli/usage.md#keep-a-sandbox-running-in-the-background):
it keeps running until someone stops or removes it, including after you attach
to it and disconnect. When a workload, mixin, or set declares the capability,
it applies to the whole sandbox.
@y
A sandbox created with this kit behaves like one started with
[`sbx run --detach`](/manuals/sandboxes-cli/usage.md#keep-a-sandbox-running-in-the-background):
it keeps running until someone stops or removes it, including after you attach
to it and disconnect. When a workload, mixin, or set declares the capability,
it applies to the whole sandbox.
@z

@x
Local sandboxes support this capability. If the kit also works when the
sandbox stops after its sessions end, set `optional: true` on the entry.
`sbx --cloud` skips an optional entry and refuses a kit that requires the
capability.
@y
Local sandboxes support this capability. If the kit also works when the
sandbox stops after its sessions end, set `optional: true` on the entry.
`sbx --cloud` skips an optional entry and refuses a kit that requires the
capability.
@z
