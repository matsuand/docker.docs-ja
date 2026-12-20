%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Claude Code
weight: 10
description: |
  Use Claude Code in Docker Sandboxes with authentication, local models,
  configuration, and YOLO mode for AI-assisted development.
keywords: docker sandboxes, claude code, anthropic, ai agent, sbx, local models, llmman, ollama
@y
title: Claude Code
weight: 10
description: |
  Use Claude Code in Docker Sandboxes with authentication, local models,
  configuration, and YOLO mode for AI-assisted development.
keywords: docker sandboxes, claude code, anthropic, ai agent, sbx, local models, llmman, ollama
@z

@x
The following instructions apply to local sandboxes. To launch Claude Code in the cloud,
see [Get started with cloud sandboxes](../cloud/_index.md#get-started).
@y
The following instructions apply to local sandboxes. To launch Claude Code in the cloud,
see [Get started with cloud sandboxes](../cloud/_index.md#get-started).
@z

@x
Official documentation: [Claude Code](https://code.claude.com/docs)
@y
Official documentation: [Claude Code](https://code.claude.com/docs)
@z

@x
## Quick start
@y
## Quick start
@z

@x
Launch Claude Code in a sandbox by pointing it at a project directory:
@y
Launch Claude Code in a sandbox by pointing it at a project directory:
@z

@x
```console
$ sbx run claude ~/my-project
```
@y
```console
$ sbx run claude ~/my-project
```
@z

@x
To start Claude with a specific prompt in the current directory:
@y
To start Claude with a specific prompt in the current directory:
@z

@x
```console
$ sbx run --name my-sandbox claude -- "Add error handling to the login function"
```
@y
```console
$ sbx run --name my-sandbox claude -- "Add error handling to the login function"
```
@z

@x
Everything after `--` is passed directly to Claude Code. You can also pipe in a
prompt from a file with `-- "$(cat prompt.txt)"`.
@y
Everything after `--` is passed directly to Claude Code. You can also pipe in a
prompt from a file with `-- "$(cat prompt.txt)"`.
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
To keep Claude Code conversations when you remove and recreate a local sandbox,
add its session mixin when creating the sandbox. See
[Preserve Claude Code and Codex conversations](/manuals/sandboxes-cli/use-kits.md#preserve-claude-code-and-codex-conversations)
for commands and steps to resume a conversation.
@y
To keep Claude Code conversations when you remove and recreate a local sandbox,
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
For the default Anthropic models, Claude Code requires either an Anthropic
API key or a Claude subscription. For other models, see
[Use a local model](#use-a-local-model).
@y
For the default Anthropic models, Claude Code requires either an Anthropic
API key or a Claude subscription. For other models, see
[Use a local model](#use-a-local-model).
@z

@x
**API key**: Store your key using
[stored secrets](/manuals/sandboxes-cli/configuration/credentials/_index.md#store-a-secret):
@y
**API key**: Store your key using
[stored secrets](/manuals/sandboxes-cli/configuration/credentials/_index.md#store-a-secret):
@z

@x
```console
$ sbx secret set anthropic
```
@y
```console
$ sbx secret set anthropic
```
@z

@x
**Claude subscription**: If no API key is set, use the `/login` command inside
Claude Code to authenticate via OAuth.
@y
**Claude subscription**: If no API key is set, use the `/login` command inside
Claude Code to authenticate via OAuth.
@z

@x
## Configuration
@y
## Configuration
@z

@x
Sandboxes don't pick up user-level configuration from your host, such as
`~/.claude`. Only project-level configuration in the working directory is
available inside the sandbox. See
[Why doesn't the sandbox use my user-level agent configuration?](../faq.md#why-doesnt-the-sandbox-use-my-user-level-agent-configuration)
for workarounds.
@y
Sandboxes don't pick up user-level configuration from your host, such as
`~/.claude`. Only project-level configuration in the working directory is
available inside the sandbox. See
[Why doesn't the sandbox use my user-level agent configuration?](../faq.md#why-doesnt-the-sandbox-use-my-user-level-agent-configuration)
for workarounds.
@z

@x
### Remote control
@y
### Remote control
@z

@x
To use Claude Code's `/remote-control` command inside a sandbox, turn on
[`claude.remoteControl`](../configuration/settings.md#clauderemotecontrol):
@y
To use Claude Code's `/remote-control` command inside a sandbox, turn on
[`claude.remoteControl`](../configuration/settings.md#clauderemotecontrol):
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
Remote Control environment and session credentials stay on the host. Docker
Sandboxes doesn't pass remotely supplied environment variables or MCP
configuration into the sandbox. Set `claude.remoteControl` to `false` to stop
the proxy from supplying Remote Control credentials to running sandboxes.
@y
Remote Control environment and session credentials stay on the host. Docker
Sandboxes doesn't pass remotely supplied environment variables or MCP
configuration into the sandbox. Set `claude.remoteControl` to `false` to stop
the proxy from supplying Remote Control credentials to running sandboxes.
@z

@x
### Claude in Chrome
@y
### Claude in Chrome
@z

@x
Claude in Chrome lets sandboxed Claude Code work with tabs in your host browser.
Access is off by default. To use it:
@y
Claude in Chrome lets sandboxed Claude Code work with tabs in your host browser.
Access is off by default. To use it:
@z

@x
1. Install the Claude in Chrome extension in your host browser and sign in.
   Use the same account for the extension and Claude Code's subscription OAuth
   login. Your organization must permit the extension. An API key alone isn't
   sufficient.
2. On your host, enable
   [`claude.chrome`](../configuration/settings.md#claudechrome):
@y
1. Install the Claude in Chrome extension in your host browser and sign in.
   Use the same account for the extension and Claude Code's subscription OAuth
   login. Your organization must permit the extension. An API key alone isn't
   sufficient.
2. On your host, enable
   [`claude.chrome`](../configuration/settings.md#claudechrome):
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
3. Start Claude Code with `--chrome` in a Claude sandbox:
@y
3. Start Claude Code with `--chrome` in a Claude sandbox:
@z

@x
   ```console
   $ sbx run --name <sandbox-name> -- --chrome
   ```
@y
   ```console
   $ sbx run --name <sandbox-name> -- --chrome
   ```
@z

@x
Ask Claude to open a tab, navigate to a page, or read its contents. Docker
Sandboxes authenticates the browser connection with your stored Claude OAuth
login without exposing the token inside the sandbox.
@y
Ask Claude to open a tab, navigate to a page, or read its contents. Docker
Sandboxes authenticates the browser connection with your stored Claude OAuth
login without exposing the token inside the sandbox.
@z

@x
To block further browser connections, run on your host:
@y
To block further browser connections, run on your host:
@z

@x
```console
$ sbx settings set claude.chrome false
```
@y
```console
$ sbx settings set claude.chrome false
```
@z

@x
This blocks new connections from running sandboxes without recreating them.
It doesn't end an established browser connection. End existing Claude browser
sessions to revoke active access.
@y
This blocks new connections from running sandboxes without recreating them.
It doesn't end an established browser connection. End existing Claude browser
sessions to revoke active access.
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
claude --dangerously-skip-permissions
```
@y
```text
claude --dangerously-skip-permissions
```
@z

@x
Use `/permissions` in Claude Code to review its permission settings. To
choose a different launch command for future sandboxes, set it in an
[environment file](../configuration/environment-files.md#set-the-launch-command)
or in [your own workload kit](/manuals/sandboxes/kits/author/build-an-agent.md).
@y
Use `/permissions` in Claude Code to review its permission settings. To
choose a different launch command for future sandboxes, set it in an
[environment file](../configuration/environment-files.md#set-the-launch-command)
or in [your own workload kit](/manuals/sandboxes/kits/author/build-an-agent.md).
@z

@x
Arguments after `--` are added after the default flags when the first one is
itself a flag (begins with `-`), so `--dangerously-skip-permissions` is
preserved:
@y
Arguments after `--` are added after the default flags when the first one is
itself a flag (begins with `-`), so `--dangerously-skip-permissions` is
preserved:
@z

@x
```console
$ sbx run --name <sandbox-name> -- -c   # runs claude --dangerously-skip-permissions -c
```
@y
```console
$ sbx run --name <sandbox-name> -- -c   # runs claude --dangerously-skip-permissions -c
```
@z

@x
For prompts and subcommands, see
[Pass arguments to an agent](../usage.md#pass-arguments-to-an-agent).
@y
For prompts and subcommands, see
[Pass arguments to an agent](../usage.md#pass-arguments-to-an-agent).
@z

@x
See the [Claude Code CLI reference](https://code.claude.com/docs/en/cli-reference)
for available options.
@y
See the [Claude Code CLI reference](https://code.claude.com/docs/en/cli-reference)
for available options.
@z

@x
## Agents view
@y
## Agents view
@z

@x
Claude Code's [agents view](https://code.claude.com/docs/en/agent-view)
starts background sessions that run tasks in parallel. Pair it with
[clone mode](../workflows/git.md#clone-mode) to keep their changes inside the
sandbox:
@y
Claude Code's [agents view](https://code.claude.com/docs/en/agent-view)
starts background sessions that run tasks in parallel. Pair it with
[clone mode](../workflows/git.md#clone-mode) to keep their changes inside the
sandbox:
@z

@x
```console
$ sbx run --clone claude . -- agents
```
@y
```console
$ sbx run --clone claude . -- agents
```
@z

@x
To use bypass-permissions mode with the `agents` subcommand, pass the flag
explicitly:
@y
To use bypass-permissions mode with the `agents` subcommand, pass the flag
explicitly:
@z

@x
```console
$ sbx run --clone claude . -- --dangerously-skip-permissions agents
```
@y
```console
$ sbx run --clone claude . -- --dangerously-skip-permissions agents
```
@z

@x
For simultaneous tasks, each background session needs a separate worktree or
clone. Branches alone don't isolate edits in one working directory. How Claude
Code manages working directories depends on the task, configuration, and
project instructions. The `--clone` flag doesn't control this behavior. Ask
Claude Code to create a separate worktree for each task inside the sandbox.
@y
For simultaneous tasks, each background session needs a separate worktree or
clone. Branches alone don't isolate edits in one working directory. How Claude
Code manages working directories depends on the task, configuration, and
project instructions. The `--clone` flag doesn't control this behavior. Ask
Claude Code to create a separate worktree for each task inside the sandbox.
@z

@x
To review a branch created by a session, fetch the
`sandbox-<sandbox-name>` remote from the host:
@y
To review a branch created by a session, fetch the
`sandbox-<sandbox-name>` remote from the host:
@z

@x
```console
$ git fetch sandbox-<sandbox-name>
$ git diff main..sandbox-<sandbox-name>/<branch>
```
@y
```console
$ git fetch sandbox-<sandbox-name>
$ git diff main..sandbox-<sandbox-name>/<branch>
```
@z

@x
See [Git workflows](../workflows/git.md) for clone-mode details.
@y
See [Git workflows](../workflows/git.md) for clone-mode details.
@z

@x
## Base image
@y
## Base image
@z

@x
The sandbox uses `docker/sandbox-templates:claude-code`. See
[Base images](/manuals/sandboxes/kits/author/base-images.md) to build your own image on top of
this base.
@y
The sandbox uses `docker/sandbox-templates:claude-code`. See
[Base images](/manuals/sandboxes/kits/author/base-images.md) to build your own image on top of
this base.
@z

@x
## Use a local model
@y
## Use a local model
@z

@x
For local models, hosted providers, and custom inference endpoints, see
[Use local and hosted models](../configuration/models.md).
@y
For local models, hosted providers, and custom inference endpoints, see
[Use local and hosted models](../configuration/models.md).
@z
