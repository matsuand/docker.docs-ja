%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

% __SUBDIR__ 対応

@x
title: Cloud sandboxes
description: Use the sbx CLI to run agents in isolated microVMs on Docker-managed infrastructure. Manage cloud sandbox lifetimes, storage, and compute sizes.
keywords: docker sandboxes, cloud sandboxes, sbx cloud, ai agents, web console
@y
title: Cloud sandboxes
description: Use the sbx CLI to run agents in isolated microVMs on Docker-managed infrastructure. Manage cloud sandbox lifetimes, storage, and compute sizes.
keywords: docker sandboxes, cloud sandboxes, sbx cloud, ai agents, web console
@z

@x
A cloud sandbox runs on Docker-managed infrastructure, so the agent can keep
working even when your computer is offline. Use the same CLI you use locally
and add `--cloud` to commands that support it. For example, list your cloud
sandboxes:
@y
A cloud sandbox runs on Docker-managed infrastructure, so the agent can keep
working even when your computer is offline. Use the same CLI you use locally
and add `--cloud` to commands that support it. For example, list your cloud
sandboxes:
@z

@x
```console
$ sbx --cloud ls
```
@y
```console
$ sbx --cloud ls
```
@z

@x
Cloud and local sandboxes have separate state and different capabilities. A
cloud sandbox can't mount a host workspace or use host hardware, and its
secrets, network policy, ports, and lifecycle are managed in the cloud. See
[Local and cloud differences](/manuals/sandboxes/local-and-cloud.md) before adapting a local
workflow.
@y
Cloud and local sandboxes have separate state and different capabilities. A
cloud sandbox can't mount a host workspace or use host hardware, and its
secrets, network policy, ports, and lifecycle are managed in the cloud. See
[Local and cloud differences](/manuals/sandboxes/local-and-cloud.md) before adapting a local
workflow.
@z

@x
## Prerequisites
@y
## Prerequisites
@z

@x
To use cloud sandboxes, you need:
@y
To use cloud sandboxes, you need:
@z

@x
- The [`sbx` CLI](../install.md), version 0.45.0 or later
- An individual Docker account with an active
  [cloud sandbox subscription](/manuals/sandboxes-web/signup.md#activate-cloud-access)
@y
- The [`sbx` CLI](../install.md), version 0.45.0 or later
- An individual Docker account with an active
  [cloud sandbox subscription](/manuals/sandboxes-web/signup.md#activate-cloud-access)
@z

@x
This walkthrough uses a [pay-as-you-go compute size](/manuals/subscription-billing/plans/docker-sandboxes.md#sandbox-compute).
@y
This walkthrough uses a [pay-as-you-go compute size](/manuals/subscription-billing/plans/docker-sandboxes.md#sandbox-compute).
@z

@x
### Sign in from the CLI
@y
### Sign in from the CLI
@z

@x
Sign in with the same Docker account you used to subscribe:
@y
Sign in with the same Docker account you used to subscribe:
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
For CI and other environments without a browser, sign in with a Docker
Personal Access Token (PAT) for the subscribed account:
@y
For CI and other environments without a browser, sign in with a Docker
Personal Access Token (PAT) for the subscribed account:
@z

@x
```console
$ echo "$DOCKER_PAT" | sbx login --username <your-docker-id> --password-stdin
```
@y
```console
$ echo "$DOCKER_PAT" | sbx login --username <your-docker-id> --password-stdin
```
@z

@x
For PAT setup instructions, see [CI and headless use](../workflows/automation.md).
@y
For PAT setup instructions, see [CI and headless use](../workflows/automation.md).
@z

@x
Check cloud connectivity and account access:
@y
Check cloud connectivity and account access:
@z

@x
```console
$ sbx --cloud diagnose
```
@y
```console
$ sbx --cloud diagnose
```
@z

@x
If the check reports that your account doesn't have access, follow
[Check account access](/manuals/sandboxes-web/signup.md#check-account-access).
@y
If the check reports that your account doesn't have access, follow
[Check account access](/manuals/sandboxes-web/signup.md#check-account-access).
@z

@x
## Get started
@y
## Get started
@z

@x
The pay-as-you-go sandbox in this walkthrough has a one-hour time limit.
To choose a different lifetime or timeout action, see
[Manage cloud sandbox lifetimes](lifetimes.md).
@y
The pay-as-you-go sandbox in this walkthrough has a one-hour time limit.
To choose a different lifetime or timeout action, see
[Manage cloud sandbox lifetimes](lifetimes.md).
@z

@x
Create a Claude Code sandbox without attaching. Both examples allow GitHub
access so you can clone the public project in the next step.
@y
Create a Claude Code sandbox without attaching. Both examples allow GitHub
access so you can clone the public project in the next step.
@z

@x
- To use your Docker inference credits, create the sandbox with the inference kit:
@y
- To use your Docker inference credits, create the sandbox with the inference kit:
@z

@x
  ```console
  $ sbx --cloud create --name cloud-project --allow-network github.com:443 --kit docker/inference claude
  ```
@y
  ```console
  $ sbx --cloud create --name cloud-project --allow-network github.com:443 --kit docker/inference claude
  ```
@z

@x
- With your own Anthropic API key, save the key in the cloud secret store:
@y
- With your own Anthropic API key, save the key in the cloud secret store:
@z

@x
  ```console
  $ sbx --cloud secret set anthropic
  $ sbx --cloud create --name cloud-project --allow-network github.com:443 claude
  ```
@y
  ```console
  $ sbx --cloud secret set anthropic
  $ sbx --cloud create --name cloud-project --allow-network github.com:443 claude
  ```
@z

@x
Cloud sandboxes don't accept a local workspace path. Clone the public
[Welcome to Docker repository](https://github.com/docker/welcome-to-docker)
inside the sandbox:
@y
Cloud sandboxes don't accept a local workspace path. Clone the public
[Welcome to Docker repository](https://github.com/docker/welcome-to-docker)
inside the sandbox:
@z

@x
```console
$ sbx --cloud exec cloud-project git clone \
    https://github.com/docker/welcome-to-docker.git /home/agent/workspace/project
```
@y
```console
$ sbx --cloud exec cloud-project git clone \
    https://github.com/docker/welcome-to-docker.git /home/agent/workspace/project
```
@z

@x
Attach to the agent:
@y
Attach to the agent:
@z

@x
```console
$ sbx --cloud attach cloud-project
```
@y
```console
$ sbx --cloud attach cloud-project
```
@z

@x
Ask Claude to inspect `/home/agent/workspace/project` and write a description
of the application to `/home/agent/workspace/review.md`. When the file is ready,
press `Ctrl+\` to detach and leave the agent running.
@y
Ask Claude to inspect `/home/agent/workspace/project` and write a description
of the application to `/home/agent/workspace/review.md`. When the file is ready,
press `Ctrl+\` to detach and leave the agent running.
@z

@x
Copy the result to your machine:
@y
Copy the result to your machine:
@z

@x
```console
$ sbx --cloud cp cloud-project:/home/agent/workspace/review.md ./review.md
```
@y
```console
$ sbx --cloud cp cloud-project:/home/agent/workspace/review.md ./review.md
```
@z

@x
Read the result, then remove the sandbox when you're finished:
@y
Read the result, then remove the sandbox when you're finished:
@z

@x
```console
$ sbx --cloud rm cloud-project
```
@y
```console
$ sbx --cloud rm cloud-project
```
@z

@x
Removal deletes files stored only in the sandbox. For your own projects, see
[Transfer files](usage.md#transfer-files) and
[Authenticate cloud agents](/manuals/sandboxes-cli/configuration/credentials/_index.md#store-a-secret) before cloning private repositories.
@y
Removal deletes files stored only in the sandbox. For your own projects, see
[Transfer files](usage.md#transfer-files) and
[Authenticate cloud agents](/manuals/sandboxes-cli/configuration/credentials/_index.md#store-a-secret) before cloning private repositories.
@z

@x
For step-by-step sharing, remote development, and local handoff workflows, see
[Docker Sandboxes guides](/manuals/sandboxes-web/guides/_index.md).
@y
For step-by-step sharing, remote development, and local handoff workflows, see
[Docker Sandboxes guides](/manuals/sandboxes-web/guides/_index.md).
@z

@x
## Learn more
@y
## Learn more
@z

@x
- [Sign up for Docker Sandboxes](/manuals/sandboxes-web/signup.md) covers plans and account access
- [Local and cloud differences](/manuals/sandboxes/local-and-cloud.md) compares the two execution
  environments
- [Use cloud sandboxes](usage.md) covers creation, files, ports, and lifecycle
- [Authenticate cloud agents](/manuals/sandboxes-cli/configuration/credentials/_index.md#store-a-secret) covers cloud-specific secrets,
  API keys, and OAuth
- [Manage cloud network policy](network-policy.md) covers account-level and
  sandbox-level network access
- [Move a sandbox](move.md) explains filesystem transfers between local and
  cloud environments
- [`sbx` CLI reference](/reference/cli/sbx/) lists commands and options
@y
- [Sign up for Docker Sandboxes](/manuals/sandboxes-web/signup.md) covers plans and account access
- [Local and cloud differences](/manuals/sandboxes/local-and-cloud.md) compares the two execution
  environments
- [Use cloud sandboxes](usage.md) covers creation, files, ports, and lifecycle
- [Authenticate cloud agents](/manuals/sandboxes-cli/configuration/credentials/_index.md#store-a-secret) covers cloud-specific secrets,
  API keys, and OAuth
- [Manage cloud network policy](network-policy.md) covers account-level and
  sandbox-level network access
- [Move a sandbox](move.md) explains filesystem transfers between local and
  cloud environments
- [`sbx` CLI reference](__SUBDIR__/reference/cli/sbx/) lists commands and options
@z
