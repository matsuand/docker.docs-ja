%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Codex
@y
title: Codex
@z

@x
description: |
  Use OpenAI Codex in Docker Sandboxes with API key authentication and YOLO
  mode configuration.
keywords: docker sandboxes, codex, openai, ai agent, sbx
@y
description: |
  Use OpenAI Codex in Docker Sandboxes with API key authentication and YOLO
  mode configuration.
keywords: docker sandboxes, codex, openai, ai agent, sbx
@z

@x
{{% include "sandboxes-local-scope.md" %}}
@y
{{% include "sandboxes-local-scope.md" %}}
@z

@x
Official documentation: [Codex CLI](https://developers.openai.com/codex/cli)
@y
Official documentation: [Codex CLI](https://developers.openai.com/codex/cli)
@z

@x
## Quick start
@y
## Quick start
@z

@x
Create a sandbox and run Codex for a project directory:
@y
Create a sandbox and run Codex for a project directory:
@z

@x
```console
$ sbx run codex ~/my-project
```
@y
```console
$ sbx run codex ~/my-project
```
@z

@x
`sbx run` defaults the workspace to the current directory:
@y
`sbx run` defaults the workspace to the current directory:
@z

@x
```console
$ cd ~/my-project
$ sbx run codex
```
@y
```console
$ cd ~/my-project
$ sbx run codex
```
@z

@x
To create a [mountless sandbox](../usage.md#choose-a-workspace), use
`sbx create` without a workspace path, then attach by name.
@y
To create a [mountless sandbox](../usage.md#choose-a-workspace), use
`sbx create` without a workspace path, then attach by name.
@z

@x
## Preserve conversations after sandbox removal
@y
## Preserve conversations after sandbox removal
@z

@x
To keep Codex conversations when you remove and recreate a local sandbox,
add its session mixin when creating the sandbox. See
[Preserve Claude Code and Codex conversations](/manuals/sandboxes-cli/use-kits.md#preserve-claude-code-and-codex-conversations)
for commands and steps to resume a conversation.
@y
To keep Codex conversations when you remove and recreate a local sandbox,
add its session mixin when creating the sandbox. See
[Preserve Claude Code and Codex conversations](/manuals/sandboxes-cli/use-kits.md#preserve-claude-code-and-codex-conversations)
for commands and steps to resume a conversation.
@z

@x
## Authentication
@y
## Authentication
@z

@x
To use your Docker inference credits, [launch with the inference kit](../start.md#use-docker-inference).
@y
To use your Docker inference credits, [launch with the inference kit](../start.md#use-docker-inference).
@z

@x
For the default OpenAI models, `sbx run codex` prompts you to authenticate on
your host if you haven't stored an OpenAI credential. Authentication happens
before launching the sandbox, so credentials are never exposed inside it.
@y
For the default OpenAI models, `sbx run codex` prompts you to authenticate on
your host if you haven't stored an OpenAI credential. Authentication happens
before launching the sandbox, so credentials are never exposed inside it.
@z

@x
To set up authentication ahead of time, choose one of the following methods.
@y
To set up authentication ahead of time, choose one of the following methods.
@z

@x
**OAuth**: Start the OAuth flow on your host with:
@y
**OAuth**: Start the OAuth flow on your host with:
@z

@x
```console
$ sbx secret set openai --oauth
```
@y
```console
$ sbx secret set openai --oauth
```
@z

@x
This opens a browser window for authentication and stores the resulting tokens
in your OS keychain. The OAuth flow runs on the host, not inside the sandbox,
so browser-based authentication works without any extra setup.
@y
This opens a browser window for authentication and stores the resulting tokens
in your OS keychain. The OAuth flow runs on the host, not inside the sandbox,
so browser-based authentication works without any extra setup.
@z

@x
**API key**: Store your OpenAI API key using
[stored secrets](/manuals/sandboxes-cli/configuration/credentials/_index.md#store-a-secret):
@y
**API key**: Store your OpenAI API key using
[stored secrets](/manuals/sandboxes-cli/configuration/credentials/_index.md#store-a-secret):
@z

@x
```console
$ sbx secret set openai
```
@y
```console
$ sbx secret set openai
```
@z

@x
See [Credentials](/manuals/sandboxes-cli/configuration/credentials/_index.md) for more details.
@y
See [Credentials](/manuals/sandboxes-cli/configuration/credentials/_index.md) for more details.
@z

@x
## Model selection
@y
## Model selection
@z

@x
To use Codex with a local model or another inference provider, see
[Use local and hosted models](../configuration/models.md).
@y
To use Codex with a local model or another inference provider, see
[Use local and hosted models](../configuration/models.md).
@z

@x
## Configuration
@y
## Configuration
@z

@x
Sandboxes don't pick up user-level configuration from your host, such as
`~/.codex`. Only project-level configuration in the working directory is
available inside the sandbox. See
[Why doesn't the sandbox use my user-level agent configuration?](../faq.md#why-doesnt-the-sandbox-use-my-user-level-agent-configuration)
for workarounds.
@y
Sandboxes don't pick up user-level configuration from your host, such as
`~/.codex`. Only project-level configuration in the working directory is
available inside the sandbox. See
[Why doesn't the sandbox use my user-level agent configuration?](../faq.md#why-doesnt-the-sandbox-use-my-user-level-agent-configuration)
for workarounds.
@z

@x
### Default startup command
@y
### Default startup command
@z

@x
Without extra args, the sandbox runs:
@y
Without extra args, the sandbox runs:
@z

@x
```text
codex --dangerously-bypass-approvals-and-sandbox
```
@y
```text
codex --dangerously-bypass-approvals-and-sandbox
```
@z

@x
To keep bypass mode when passing a prompt, lead with the flag:
@y
To keep bypass mode when passing a prompt, lead with the flag:
@z

@x
```console
$ sbx run --name <sandbox-name> -- --dangerously-bypass-approvals-and-sandbox "fix the build"
```
@y
```console
$ sbx run --name <sandbox-name> -- --dangerously-bypass-approvals-and-sandbox "fix the build"
```
@z

@x
For argument forwarding rules, see
[Pass arguments to an agent](../usage.md#pass-arguments-to-an-agent).
@y
For argument forwarding rules, see
[Pass arguments to an agent](../usage.md#pass-arguments-to-an-agent).
@z

@x
## Base image
@y
## Base image
@z

@x
Template: `docker/sandbox-templates:codex`
@y
Template: `docker/sandbox-templates:codex`
@z

@x
See [Customize](/manuals/sandboxes/kits/_index.md) to pre-install tools or customize this
environment.
@y
See [Customize](/manuals/sandboxes/kits/_index.md) to pre-install tools or customize this
environment.
@z
