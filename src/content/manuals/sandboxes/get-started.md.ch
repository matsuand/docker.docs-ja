%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Get started with Docker Sandboxes
linkTitle: Get started
description: Start a coding agent in a local sandbox, choose a model provider, and learn how to run the agent in the cloud.
keywords: docker sandboxes, local, cloud, inference, coding agents
@y
title: Get started with Docker Sandboxes
linkTitle: Get started
description: Start a coding agent in a local sandbox, choose a model provider, and learn how to run the agent in the cloud.
keywords: docker sandboxes, local, cloud, inference, coding agents
@z

@x
Start a coding agent in a local sandbox and work with files on your
computer. You can also launch a separate sandbox in the cloud.
@y
Start a coding agent in a local sandbox and work with files on your
computer. You can also launch a separate sandbox in the cloud.
@z

@x
Prefer to work in a browser? [Launch an agent in the web console](/manuals/sandboxes-web/start.md)
to use a cloud sandbox without installing the CLI.
@y
Prefer to work in a browser? [Launch an agent in the web console](/manuals/sandboxes-web/start.md)
to use a cloud sandbox without installing the CLI.
@z

@x
## Start locally
@y
## Start locally
@z

@x
[Install the CLI](/manuals/sandboxes-cli/install.md) and sign in to Docker:
@y
[Install the CLI](/manuals/sandboxes-cli/install.md) and sign in to Docker:
@z

@x
```console
$ sbx login
```
@y
```console
$ sbx login
```
@z

@x
In your terminal, open the project directory you want the agent to work in.
The agent can edit files in this directory.
@y
In your terminal, open the project directory you want the agent to work in.
The agent can edit files in this directory.
@z

@x
Choose your agent below. You can use [Docker AI Models](models.md) with
[prepaid inference credits](/manuals/subscription-billing/plans/docker-sandboxes.md#add-funds)
or connect your own model provider with an API key or supported subscription.
@y
Choose your agent below. You can use [Docker AI Models](models.md) with
[prepaid inference credits](/manuals/subscription-billing/plans/docker-sandboxes.md#add-funds)
or connect your own model provider with an API key or supported subscription.
@z

@x
{{< tabs group="coding-agent" >}}
{{< tab name="Claude Code" >}}
@y
{{< tabs group="coding-agent" >}}
{{< tab name="Claude Code" >}}
@z

@x
To use Docker AI Models, add the `docker/inference` [kit](kits/_index.md):
@y
To use Docker AI Models, add the `docker/inference` [kit](kits/_index.md):
@z

@x
```console
$ sbx run --name first-local --kit docker/inference claude
```
@y
```console
$ sbx run --name first-local --kit docker/inference claude
```
@z

@x
To use an Anthropic API key, [save the key as a secret](/manuals/sandboxes-cli/configuration/credentials/_index.md#store-a-secret)
at the prompt, then start Claude Code:
@y
To use an Anthropic API key, [save the key as a secret](/manuals/sandboxes-cli/configuration/credentials/_index.md#store-a-secret)
at the prompt, then start Claude Code:
@z

@x
```console
$ sbx secret set anthropic
$ sbx run --name first-local claude
```
@y
```console
$ sbx secret set anthropic
$ sbx run --name first-local claude
```
@z

@x
If you use a Claude subscription, run `sbx run --name first-local claude`
and enter `/login` at the Claude Code prompt.
@y
If you use a Claude subscription, run `sbx run --name first-local claude`
and enter `/login` at the Claude Code prompt.
@z

@x
{{< /tab >}}
{{< tab name="Codex" >}}
@y
{{< /tab >}}
{{< tab name="Codex" >}}
@z

@x
To use Docker AI Models, add the `docker/inference` [kit](kits/_index.md):
@y
To use Docker AI Models, add the `docker/inference` [kit](kits/_index.md):
@z

@x
```console
$ sbx run --name first-local --kit docker/inference codex
```
@y
```console
$ sbx run --name first-local --kit docker/inference codex
```
@z

@x
To use an OpenAI API key, [save the key as a secret](/manuals/sandboxes-cli/configuration/credentials/_index.md#store-a-secret)
at the prompt, then start Codex:
@y
To use an OpenAI API key, [save the key as a secret](/manuals/sandboxes-cli/configuration/credentials/_index.md#store-a-secret)
at the prompt, then start Codex:
@z

@x
```console
$ sbx secret set openai
$ sbx run --name first-local codex
```
@y
```console
$ sbx secret set openai
$ sbx run --name first-local codex
```
@z

@x
To use a ChatGPT subscription, run `sbx secret set openai --oauth`
in place of the API key command, then start Codex.
@y
To use a ChatGPT subscription, run `sbx secret set openai --oauth`
in place of the API key command, then start Codex.
@z

@x
{{< /tab >}}
{{< tab name="OpenCode" >}}
@y
{{< /tab >}}
{{< tab name="OpenCode" >}}
@z

@x
To use Docker AI Models, add the `docker/inference` [kit](kits/_index.md):
@y
To use Docker AI Models, add the `docker/inference` [kit](kits/_index.md):
@z

@x
```console
$ sbx run --name first-local --kit docker/inference opencode
```
@y
```console
$ sbx run --name first-local --kit docker/inference opencode
```
@z

@x
To use an OpenAI API key, [save the key as a secret](/manuals/sandboxes-cli/configuration/credentials/_index.md#store-a-secret)
at the prompt, then start OpenCode:
@y
To use an OpenAI API key, [save the key as a secret](/manuals/sandboxes-cli/configuration/credentials/_index.md#store-a-secret)
at the prompt, then start OpenCode:
@z

@x
```console
$ sbx secret set openai
$ sbx run --name first-local opencode
```
@y
```console
$ sbx secret set openai
$ sbx run --name first-local opencode
```
@z

@x
OpenCode detects the stored key. Choose OpenAI in the model selector, or
[configure another provider](/manuals/sandboxes-cli/agents/opencode.md#authentication).
@y
OpenCode detects the stored key. Choose OpenAI in the model selector, or
[configure another provider](/manuals/sandboxes-cli/agents/opencode.md#authentication).
@z

@x
{{< /tab >}}
{{< /tabs >}}
@y
{{< /tab >}}
{{< /tabs >}}
@z

@x
If the CLI prompts you for a [network policy](network-access.md#starting-policies),
choose **Balanced** to allow connections to common development services.
@y
If the CLI prompts you for a [network policy](network-access.md#starting-policies),
choose **Balanced** to allow connections to common development services.
@z

@x
When the agent's prompt appears, you're working inside the sandbox. Tools
the agent installs stay there. Edits to your project files appear in your
editor.
@y
When the agent's prompt appears, you're working inside the sandbox. Tools
the agent installs stay there. Edits to your project files appear in your
editor.
@z

@x
### Return to your local sandbox
@y
### Return to your local sandbox
@z

@x
After you exit the agent, you can reopen the same sandbox from your terminal:
@y
After you exit the agent, you can reopen the same sandbox from your terminal:
@z

@x
```console
$ sbx run --name first-local
```
@y
```console
$ sbx run --name first-local
```
@z

@x
When you no longer need the sandbox, run `sbx rm first-local`. This deletes
the sandbox's own files. Changes to your shared project directory remain
on your computer.
@y
When you no longer need the sandbox, run `sbx rm first-local`. This deletes
the sandbox's own files. Changes to your shared project directory remain
on your computer.
@z

@x
## Try a cloud sandbox
@y
## Try a cloud sandbox
@z

@x
A cloud sandbox can keep working while your computer is offline. To start
one, [choose a plan](/manuals/sandboxes-web/signup.md#choose-a-plan) for the
Docker account you use with the CLI. Both sbx flex and sbx + offer
[pay-as-you-go compute](#use-pay-as-you-go-compute). The sbx + plan also
includes one cloud sandbox at no extra compute charge.
@y
A cloud sandbox can keep working while your computer is offline. To start
one, [choose a plan](/manuals/sandboxes-web/signup.md#choose-a-plan) for the
Docker account you use with the CLI. Both sbx flex and sbx + offer
[pay-as-you-go compute](#use-pay-as-you-go-compute). The sbx + plan also
includes one cloud sandbox at no extra compute charge.
@z

@x
### Use your included sandbox
@y
### Use your included sandbox
@z

@x
For Docker AI Models, [launch the sandbox in the web console](/manuals/sandboxes-web/start.md).
Choose your agent and model, then select **Included** for the compute size.
@y
For Docker AI Models, [launch the sandbox in the web console](/manuals/sandboxes-web/start.md).
Choose your agent and model, then select **Included** for the compute size.
@z

@x
To run Claude Code with an Anthropic API key, use `--type included`
with the CLI (`sbx` v0.57.0 or later):
@y
To run Claude Code with an Anthropic API key, use `--type included`
with the CLI (`sbx` v0.57.0 or later):
@z

@x
```console
$ sbx --cloud secret set anthropic
$ sbx run --cloud --type included claude
```
@y
```console
$ sbx --cloud secret set anthropic
$ sbx run --cloud --type included claude
```
@z

@x
The CLI requires [pay-as-you-go compute](#use-pay-as-you-go-compute) to
combine the agent with `--kit docker/inference`. See [which kits you can
run on included compute](/manuals/sandboxes-cli/cloud/usage.md#choose-resources-and-platform).
@y
The CLI requires [pay-as-you-go compute](#use-pay-as-you-go-compute) to
combine the agent with `--kit docker/inference`. See [which kits you can
run on included compute](/manuals/sandboxes-cli/cloud/usage.md#choose-resources-and-platform).
@z

@x
### Use pay-as-you-go compute
@y
### Use pay-as-you-go compute
@z

@x
Add `--cloud` to launch a separate sandbox on Docker-managed infrastructure.
[Compute charges depend on size and runtime](/manuals/subscription-billing/plans/docker-sandboxes.md#sandbox-compute).
The examples use the default [one-hour time limit](/manuals/sandboxes-cli/cloud/lifetimes.md#set-a-deadline).
@y
Add `--cloud` to launch a separate sandbox on Docker-managed infrastructure.
[Compute charges depend on size and runtime](/manuals/subscription-billing/plans/docker-sandboxes.md#sandbox-compute).
The examples use the default [one-hour time limit](/manuals/sandboxes-cli/cloud/lifetimes.md#set-a-deadline).
@z

@x
{{< tabs group="coding-agent" >}}
{{< tab name="Claude Code" >}}
@y
{{< tabs group="coding-agent" >}}
{{< tab name="Claude Code" >}}
@z

@x
To use Docker AI Models:
@y
To use Docker AI Models:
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
To use an Anthropic API key, save it in the [cloud secret store](credentials/storage.md)
and start Claude Code:
@y
To use an Anthropic API key, save it in the [cloud secret store](credentials/storage.md)
and start Claude Code:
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
{{< /tab >}}
{{< tab name="Codex" >}}
@y
{{< /tab >}}
{{< tab name="Codex" >}}
@z

@x
To use Docker AI Models:
@y
To use Docker AI Models:
@z

@x
```console
$ sbx --cloud run --name first-cloud --kit docker/inference codex
```
@y
```console
$ sbx --cloud run --name first-cloud --kit docker/inference codex
```
@z

@x
To use an OpenAI API key, save it in the [cloud secret store](credentials/storage.md)
and start Codex:
@y
To use an OpenAI API key, save it in the [cloud secret store](credentials/storage.md)
and start Codex:
@z

@x
```console
$ sbx --cloud secret set openai
$ sbx --cloud run --name first-cloud codex
```
@y
```console
$ sbx --cloud secret set openai
$ sbx --cloud run --name first-cloud codex
```
@z

@x
To use a ChatGPT subscription, run `sbx --cloud secret set openai --oauth`
in place of the API key command, then start Codex.
@y
To use a ChatGPT subscription, run `sbx --cloud secret set openai --oauth`
in place of the API key command, then start Codex.
@z

@x
{{< /tab >}}
{{< tab name="OpenCode" >}}
@y
{{< /tab >}}
{{< tab name="OpenCode" >}}
@z

@x
To use Docker AI Models:
@y
To use Docker AI Models:
@z

@x
```console
$ sbx --cloud run --name first-cloud --kit docker/inference opencode
```
@y
```console
$ sbx --cloud run --name first-cloud --kit docker/inference opencode
```
@z

@x
To use an OpenAI API key, save it in the [cloud secret store](credentials/storage.md)
and start OpenCode:
@y
To use an OpenAI API key, save it in the [cloud secret store](credentials/storage.md)
and start OpenCode:
@z

@x
```console
$ sbx --cloud secret set openai
$ sbx --cloud run --name first-cloud opencode
```
@y
```console
$ sbx --cloud secret set openai
$ sbx --cloud run --name first-cloud opencode
```
@z

@x
Choose OpenAI in the OpenCode model selector.
@y
Choose OpenAI in the OpenCode model selector.
@z

@x
{{< /tab >}}
{{< /tabs >}}
@y
{{< /tab >}}
{{< /tabs >}}
@z

@x
The cloud sandbox starts without your local project files. Clone your
repository there or [copy files from your computer](/manuals/sandboxes-cli/cloud/usage.md#transfer-files).
@y
The cloud sandbox starts without your local project files. Clone your
repository there or [copy files from your computer](/manuals/sandboxes-cli/cloud/usage.md#transfer-files).
@z

@x
Press `Ctrl+\` to disconnect and leave the agent running. To reconnect,
run `sbx --cloud attach first-cloud`.
@y
Press `Ctrl+\` to disconnect and leave the agent running. To reconnect,
run `sbx --cloud attach first-cloud`.
@z

@x
Compute charges continue while the sandbox runs. [Save your work](lifecycle.md#keep-your-files)
before the deadline, as the sandbox may be deleted when time runs out.
@y
Compute charges continue while the sandbox runs. [Save your work](lifecycle.md#keep-your-files)
before the deadline, as the sandbox may be deleted when time runs out.
@z

@x
When you're finished, run `sbx --cloud stop first-cloud` and check its status
with
`sbx --cloud ls`. To remove the sandbox, run `sbx --cloud rm first-cloud`.
@y
When you're finished, run `sbx --cloud stop first-cloud` and check its status
with
`sbx --cloud ls`. To remove the sandbox, run `sbx --cloud rm first-cloud`.
@z

@x
## Where to go next
@y
## Where to go next
@z

@x
- Follow the [Docker Sandboxes learning path](https://docs.docker.com/learn/paths/get-started-with-docker-sandboxes/)
  to explore what an agent can access in a sandbox on your own project.
- Learn [where your files are stored](workspaces.md) and how to keep your changes.
- [Move a sandbox to the cloud](local-handoff.md) to copy installed tools and
  files stored inside the sandbox. The shared project directory stays on
  your computer.
- Compare [local and cloud sandboxes](local-and-cloud.md) to see which files and resources
  your agent can use in each environment.
- Explore [kits](kits/_index.md) to give your agent additional tools or
  package an environment for your team.
@y
- Follow the [Docker Sandboxes learning path](https://docs.docker.com/learn/paths/get-started-with-docker-sandboxes/)
  to explore what an agent can access in a sandbox on your own project.
- Learn [where your files are stored](workspaces.md) and how to keep your changes.
- [Move a sandbox to the cloud](local-handoff.md) to copy installed tools and
  files stored inside the sandbox. The shared project directory stays on
  your computer.
- Compare [local and cloud sandboxes](local-and-cloud.md) to see which files and resources
  your agent can use in each environment.
- Explore [kits](kits/_index.md) to give your agent additional tools or
  package an environment for your team.
@z
