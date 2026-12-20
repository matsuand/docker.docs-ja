%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Docker Sandboxes web console
linkTitle: Web console
description: Launch a cloud sandbox in your browser and use its terminal to work with your agent.
keywords: docker sandboxes, agents, kits, sandboxes, mcp, secrets, network policies
@y
title: Docker Sandboxes web console
linkTitle: Web console
description: Launch a cloud sandbox in your browser and use its terminal to work with your agent.
keywords: docker sandboxes, agents, kits, sandboxes, mcp, secrets, network policies
@z

% grid:

@x
  - title: Sign up
    description: Activate cloud access and review billing.
    icon: credit-card
    link: /sandboxes-web/signup/
@y
  - title: Sign up
    description: Activate cloud access and review billing.
    icon: credit-card
    link: __SUBDIR__/sandboxes-web/signup/
@z

@x
  - title: Launch an agent
    description: Choose an agent, model provider, and cloud compute size.
    icon: rocket
    link: /sandboxes-web/start/
@y
  - title: Launch an agent
    description: Choose an agent, model provider, and cloud compute size.
    icon: rocket
    link: __SUBDIR__/sandboxes-web/start/
@z

@x
  - title: Kits
    description: Find a kit or run your own public kit.
    icon: box
    link: /sandboxes-web/kits/
@y
  - title: Kits
    description: Find a kit or run your own public kit.
    icon: box
    link: __SUBDIR__/sandboxes-web/kits/
@z

@x
  - title: Sandboxes
    description: Access, pause, resume, and delete your sandboxes.
    icon: terminal
    link: /sandboxes-web/sandboxes/
@y
  - title: Sandboxes
    description: Access, pause, resume, and delete your sandboxes.
    icon: terminal
    link: __SUBDIR__/sandboxes-web/sandboxes/
@z

@x
  - title: Guides
    description: Share an app, develop remotely, or continue local work in the cloud.
    icon: terminal
    link: /sandboxes-web/guides/
@y
  - title: Guides
    description: Share an app, develop remotely, or continue local work in the cloud.
    icon: terminal
    link: __SUBDIR__/sandboxes-web/guides/
@z

@x
  - title: Schedules
    description: Run recurring tasks in a fresh sandbox.
    icon: clock
    link: /sandboxes-web/schedules/
@y
  - title: Schedules
    description: Run recurring tasks in a fresh sandbox.
    icon: clock
    link: __SUBDIR__/sandboxes-web/schedules/
@z

@x
  - title: Triggers
    description: Run tasks when GitHub or another service sends a webhook.
    icon: zap
    link: /sandboxes-web/triggers/
@y
  - title: Triggers
    description: Run tasks when GitHub or another service sends a webhook.
    icon: zap
    link: __SUBDIR__/sandboxes-web/triggers/
@z

@x
  - title: MCP
    description: Connect predefined or custom MCP servers.
    icon: cpu
    link: /sandboxes-web/mcp/
@y
  - title: MCP
    description: Connect predefined or custom MCP servers.
    icon: cpu
    link: __SUBDIR__/sandboxes-web/mcp/
@z

@x
  - title: Secrets
    description: Manage model provider and service credentials.
    icon: key
    link: /sandboxes-web/secrets/
@y
  - title: Secrets
    description: Manage model provider and service credentials.
    icon: key
    link: __SUBDIR__/sandboxes-web/secrets/
@z

@x
  - title: Policies
    description: Control outbound network access from sandboxes.
    icon: shield-check
    link: /sandboxes-web/policies/
@y
  - title: Policies
    description: Control outbound network access from sandboxes.
    icon: shield-check
    link: __SUBDIR__/sandboxes-web/policies/
@z

@x
  - title: FAQ
    description: Find answers about the launcher, private kits, policies, and retention.
    icon: circle-help
    link: /sandboxes-web/faq/
@y
  - title: FAQ
    description: Find answers about the launcher, private kits, policies, and retention.
    icon: circle-help
    link: __SUBDIR__/sandboxes-web/faq/
@z

@x
Use the web console to launch a cloud sandbox and work with the agent from
your browser. When you close the tab, the sandbox can keep running. Open
**Sandboxes** to return to the session or restore a paused sandbox.
@y
Use the web console to launch a cloud sandbox and work with the agent from
your browser. When you close the tab, the sandbox can keep running. Open
**Sandboxes** to return to the session or restore a paused sandbox.
@z

@x
If this is your first cloud sandbox, [choose a plan](signup.md#choose-a-plan).
Then [launch an agent](start.md) or [explore a sample project](guides/sample-project.md)
with an agent or a shell.
@y
If this is your first cloud sandbox, [choose a plan](signup.md#choose-a-plan).
Then [launch an agent](start.md) or [explore a sample project](guides/sample-project.md)
with an agent or a shell.
@z

@x
You can reuse these settings across sandboxes:
@y
You can reuse these settings across sandboxes:
@z

@x
- [MCP](/manuals/sandboxes-web/mcp.md) connects external tools.
- [Secrets](/manuals/sandboxes-web/secrets.md) provide credentials to
  your agent. The web console has its own saved secrets. Credentials saved
  with the cloud CLI don't appear in the launcher.
- [Network policies](/manuals/sandboxes-web/policies.md) control
  which hosts and services a sandbox can reach.
@y
- [MCP](/manuals/sandboxes-web/mcp.md) connects external tools.
- [Secrets](/manuals/sandboxes-web/secrets.md) provide credentials to
  your agent. The web console has its own saved secrets. Credentials saved
  with the cloud CLI don't appear in the launcher.
- [Network policies](/manuals/sandboxes-web/policies.md) control
  which hosts and services a sandbox can reach.
@z

@x
To work from a terminal on your computer, use the CLI for
[cloud](../sandboxes-cli/cloud/_index.md) or [local sandboxes](../sandboxes-cli/get-started.md).
@y
To work from a terminal on your computer, use the CLI for
[cloud](../sandboxes-cli/cloud/_index.md) or [local sandboxes](../sandboxes-cli/get-started.md).
@z

@x
## Explore the docs
@y
## Explore the docs
@z

@x
{{< grid >}}
@y
{{< grid >}}
@z
