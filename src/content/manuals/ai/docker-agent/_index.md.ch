%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

% __SUBDIR__ 対応 / .md リンクへの (no slash) 対応
% snip 対応 (一部)

@x
title: Docker Agent
description: Docker Agent lets you build, orchestrate, and share AI agents that work together as a team.
@y
title: Docker Agent
description: Docker Agent lets you build, orchestrate, and share AI agents that work together as a team.
@z

@x
keywords: [ai, agent, docker agent, cagent]
@y
keywords: [ai, agent, docker agent, cagent]
@z

% grid:

@x
  - title: "Quickstart"
    description: "Build and run your first agent team."
    link: /ai/docker-agent/getting-started/quickstart/
    icon: rocket
@y
  - title: "Quickstart"
    description: "Build and run your first agent team."
    link: __SUBDIR__/ai/docker-agent/getting-started/quickstart/
    icon: rocket
@z

@x
  - title: "Best practices"
    description: "Build effective agent teams."
    link: /ai/docker-agent/guides/tips/
    icon: book-open
@y
  - title: "Best practices"
    description: "Build effective agent teams."
    link: __SUBDIR__/ai/docker-agent/guides/tips/
    icon: book-open
@z

@x
  - title: "Editor integration"
    description: "Use Docker Agent from your editor through ACP."
    link: /ai/docker-agent/features/acp/
    icon: code
@y
  - title: "Editor integration"
    description: "Use Docker Agent from your editor through ACP."
    link: __SUBDIR__/ai/docker-agent/features/acp/
    icon: code
@z

@x
  - title: "MCP clients"
    description: "Use agents as tools in MCP clients."
    link: /ai/docker-agent/tools/mcp/
    icon: box
@y
  - title: "MCP clients"
    description: "Use agents as tools in MCP clients."
    link: __SUBDIR__/ai/docker-agent/tools/mcp/
    icon: box
@z

@x
  - title: "MCP Gateway"
    description: "Connect agents to external tools through the Docker MCP Gateway."
    link: /ai/mcp-catalog-and-toolkit/mcp-gateway/
    icon: box
@y
  - title: "MCP Gateway"
    description: "Connect agents to external tools through the Docker MCP Gateway."
    link: __SUBDIR__/ai/mcp-catalog-and-toolkit/mcp-gateway/
    icon: box
@z

@x
  - title: "Configuration reference"
    description: "Configure agents, model settings, and tools."
    link: /ai/docker-agent/configuration/overview/
    icon: settings
@y
  - title: "Configuration reference"
    description: "Configure agents, model settings, and tools."
    link: __SUBDIR__/ai/docker-agent/configuration/overview/
    icon: settings
@z

@x
  - title: CLI reference
    description: Find Docker Agent commands and flags for running and sharing agent teams.
    icon: terminal
    link: /ai/docker-agent/features/cli/
@y
  - title: CLI リファレンス
    description: Find Docker Agent commands and flags for running and sharing agent teams.
    icon: terminal
    link: __SUBDIR__/ai/docker-agent/features/cli/
@z


@x
[Docker Agent](https://github.com/docker/docker-agent) is an open-source framework
for building teams of specialized AI agents. Instead of prompting one
generalist model, you define agents with specific roles and instructions that
collaborate to solve problems. Run these agent teams from your terminal using
any LLM provider.
@y
[Docker Agent](https://github.com/docker/docker-agent) is an open-source framework
for building teams of specialized AI agents. Instead of prompting one
generalist model, you define agents with specific roles and instructions that
collaborate to solve problems. Run these agent teams from your terminal using
any LLM provider.
@z

@x
> [!NOTE]
> Docker Agent is a framework for building and running custom agent teams.
> For Docker's built-in AI assistant, see [Gordon](/ai/gordon/) (`docker ai`).
@y
> [!NOTE]
> Docker Agent is a framework for building and running custom agent teams.
> For Docker's built-in AI assistant, see [Gordon](__SUBDIR__/ai/gordon/) (`docker ai`).
@z

@x
## Why agent teams
@y
## Why agent teams
@z

@x
One agent handling complex work means constant context-switching. Split the work
across focused agents instead - each handles what it's best at. Docker Agent manages
the coordination.
@y
One agent handling complex work means constant context-switching. Split the work
across focused agents instead - each handles what it's best at. Docker Agent manages
the coordination.
@z

@x
Here's a two-agent team that debugs problems:
@y
Here's a two-agent team that debugs problems:
@z

@x
```yaml
agents:
  root:
    model: openai/gpt-5-mini # Change to the model that you want to use
    description: Bug investigator
    instruction: |
      Analyze error messages, stack traces, and code to find bug root causes.
      Explain what's wrong and why it's happening.
      Delegate fix implementation to the fixer agent.
    sub_agents: [fixer]
    toolsets:
      - type: filesystem
      - type: mcp
        ref: docker:duckduckgo
@y
```yaml
agents:
  root:
    model: openai/gpt-5-mini # Change to the model that you want to use
    description: Bug investigator
    instruction: |
      Analyze error messages, stack traces, and code to find bug root causes.
      Explain what's wrong and why it's happening.
      Delegate fix implementation to the fixer agent.
    sub_agents: [fixer]
    toolsets:
      - type: filesystem
      - type: mcp
        ref: docker:duckduckgo
@z

@x
  fixer:
    model: anthropic/claude-sonnet-4-5 # Change to the model that you want to use
    description: Fix implementer
    instruction: |
      Write fixes for bugs diagnosed by the investigator.
      Make minimal, targeted changes and add tests to prevent regression.
    toolsets:
      - type: filesystem
      - type: shell
```
@y
  fixer:
    model: anthropic/claude-sonnet-4-5 # Change to the model that you want to use
    description: Fix implementer
    instruction: |
      Write fixes for bugs diagnosed by the investigator.
      Make minimal, targeted changes and add tests to prevent regression.
    toolsets:
      - type: filesystem
      - type: shell
```
@z

@x
The root agent investigates and explains the problem. When it understands the
issue, it hands off to `fixer` for implementation. Each agent stays focused on
its specialty.
@y
The root agent investigates and explains the problem. When it understands the
issue, it hands off to `fixer` for implementation. Each agent stays focused on
its specialty.
@z

@x
## Installation
@y
## Installation
@z

@x
Docker Agent is included in Docker Desktop 4.63 and later. In Docker Desktop versions 4.49 through 4.62, this feature was called cagent.
@y
Docker Agent is included in Docker Desktop 4.63 and later. In Docker Desktop versions 4.49 through 4.62, this feature was called cagent.
@z

@x
For Docker Engine users or custom installations:
@y
For Docker Engine users or custom installations:
@z

@x
- **Homebrew**: `brew install docker-agent`
- **Winget**: `winget install Docker.Agent`
- **Pre-built binaries**: [GitHub
  releases](https://github.com/docker/docker-agent/releases)
- **From source**: See the [Docker Agent
  repository](https://github.com/docker/docker-agent?tab=readme-ov-file#build-from-source)
@y
- **Homebrew**: `brew install docker-agent`
- **Winget**: `winget install Docker.Agent`
- **Pre-built binaries**: [GitHub
  releases](https://github.com/docker/docker-agent/releases)
- **From source**: See the [Docker Agent
  repository](https://github.com/docker/docker-agent?tab=readme-ov-file#build-from-source)
@z

@x
The `docker-agent` binary should be copied to `~/.docker/cli-plugins` and then can be used with the `docker agent` command. Alternatively, it can be used as a standalone binary.
@y
The `docker-agent` binary should be copied to `~/.docker/cli-plugins` and then can be used with the `docker agent` command. Alternatively, it can be used as a standalone binary.
@z

@x
## Get started
@y
## Get started
@z

@x
Try the bug analyzer team:
@y
Try the bug analyzer team:
@z

@x
1. Set your API key for the model provider you want to use:
@y
1. Set your API key for the model provider you want to use:
@z

% snip command...

@x
2. Save the [example configuration](#why-agent-teams) as `debugger.yaml`.
@y
2. Save the [example configuration](#why-agent-teams) as `debugger.yaml`.
@z

@x
3. Run your agent team:
@y
3. Run your agent team:
@z

% snip command...

@x
You'll see a prompt where you can describe bugs or paste error messages. The
investigator analyzes the problem, then hands off to the fixer for
implementation.
@y
You'll see a prompt where you can describe bugs or paste error messages. The
investigator analyzes the problem, then hands off to the fixer for
implementation.
@z

@x
## How it works
@y
## How it works
@z

@x
You interact with the _root agent_, which can delegate work to sub-agents you
define. Each agent:
@y
You interact with the _root agent_, which can delegate work to sub-agents you
define. Each agent:
@z

@x
- Uses its own model and parameters
- Has its own context (agents don't share knowledge)
- Can access built-in tools like todo lists, memory, and task delegation
- Can use external tools via [MCP
  servers](/manuals/desktop/features/mcp-catalog-and-toolkit/mcp-gateway.md)
@y
- Uses its own model and parameters
- Has its own context (agents don't share knowledge)
- Can access built-in tools like todo lists, memory, and task delegation
- Can use external tools via [MCP
  servers](/manuals/desktop/features/mcp-catalog-and-toolkit/mcp-gateway.md)
@z

@x
The root agent delegates tasks to agents listed under `sub_agents`. Sub-agents
can have their own sub-agents for deeper hierarchies.
@y
The root agent delegates tasks to agents listed under `sub_agents`. Sub-agents
can have their own sub-agents for deeper hierarchies.
@z

@x
## Configuration options
@y
## Configuration options
@z

@x
Agent configurations are YAML files. A basic structure looks like this:
@y
Agent configurations are YAML files. A basic structure looks like this:
@z

@x
```yaml
agents:
  root:
    model: claude-sonnet-4-0
    description: Brief role summary
    instruction: |
      Detailed instructions for this agent...
    sub_agents: [helper]
@y
```yaml
agents:
  root:
    model: claude-sonnet-4-0
    description: Brief role summary
    instruction: |
      Detailed instructions for this agent...
    sub_agents: [helper]
@z

@x
  helper:
    model: gpt-5-mini
    description: Specialist agent role
    instruction: |
      Instructions for the helper agent...
```
@y
  helper:
    model: gpt-5-mini
    description: Specialist agent role
    instruction: |
      Instructions for the helper agent...
```
@z

@x
You can also configure model settings (like context limits), tools (including
MCP servers), and more. See the [configuration
reference](./configuration/overview/index.md)
for complete details.
@y
You can also configure model settings (like context limits), tools (including
MCP servers), and more. See the [configuration
reference](./configuration/overview/index.md)
for complete details.
@z

@x
## Share agent teams
@y
## Share agent teams
@z

@x
Agent configurations are packaged as OCI artifacts. Push and pull them like
container images:
@y
Agent configurations are packaged as OCI artifacts. Push and pull them like
container images:
@z

% snip command...

@x
Use Docker Hub or any OCI-compatible registry. Pushing creates the repository if
it doesn't exist yet.
@y
Use Docker Hub or any OCI-compatible registry. Pushing creates the repository if
it doesn't exist yet.
@z

@x
## Explore the docs
@y
## Explore the docs
@z

@x
Browse example agent configurations in the [Docker Agent
repository](https://github.com/docker/docker-agent/tree/main/examples).
@y
Browse example agent configurations in the [Docker Agent
repository](https://github.com/docker/docker-agent/tree/main/examples).
@z
