%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

% .md リンクへの (no slash) 対応

@x
title: Docker AI overview
linkTitle: Overview
description: Docker's AI tools help you build, run, and manage AI-powered applications and workflows.
@y
title: Docker AI overview
linkTitle: Overview
description: Docker's AI tools help you build, run, and manage AI-powered applications and workflows.
@z

@x
keywords: docker, ai, gordon, docker agent, sandboxes, governance, agentic platform, model runner, mcp
@y
keywords: docker, ai, gordon, docker agent, sandboxes, governance, agentic platform, model runner, mcp
@z

% grid:

@x
  - title: "Docker Sandboxes"
    description: "Run coding agents in isolated environments with the `sbx` CLI."
    link: /ai/sandboxes/
    icon: terminal
@y
  - title: "Docker Sandboxes"
    description: "Run coding agents in isolated environments with the `sbx` CLI."
    link: __SUBDIR__/ai/sandboxes/
    icon: terminal
@z

@x
  - title: "Sandboxes API and SDK"
    description: "Create and manage cloud sandboxes from your applications."
    link: /ai/sandboxes-api/
    icon: code
@y
  - title: "Sandboxes API and SDK"
    description: "Create and manage cloud sandboxes from your applications."
    link: __SUBDIR__/ai/sandboxes-api/
    icon: code
@z

@x
  - title: "AI governance"
    description: "Control sandbox access and audit actions with `sbx policy` and Docker Home."
    link: /ai/governance/
    icon: settings
@y
  - title: "AI governance"
    description: "Control sandbox access and audit actions with `sbx policy` and Docker Home."
    link: __SUBDIR__/ai/governance/
    icon: settings
@z

@x
  - title: "Docker Agentic Platform"
    description: "Run agents in cloud sandboxes through an experimental web Console."
    link: /agentic-platform/
    icon: cloud
@y
  - title: "Docker Agentic Platform"
    description: "Run agents in cloud sandboxes through an experimental web Console."
    link: __SUBDIR__/agentic-platform/
    icon: cloud
@z

@x
  - title: "Gordon"
    description: "Get AI help with Docker tasks in Docker Desktop or with `docker ai`."
    link: /ai/gordon/
    icon: terminal
@y
  - title: "Gordon"
    description: "Get AI help with Docker tasks in Docker Desktop or with `docker ai`."
    link: __SUBDIR__/ai/gordon/
    icon: terminal
@z

@x
  - title: "Model Runner"
    description: "Run AI models locally with an OpenAI-compatible API and `docker model`."
    link: /ai/model-runner/
    icon: box
@y
  - title: "Model Runner"
    description: "Run AI models locally with an OpenAI-compatible API and `docker model`."
    link: __SUBDIR__/ai/model-runner/
    icon: box
@z

@x
  - title: "MCP Catalog and Toolkit"
    description: "Connect AI tools to external services through MCP and `docker mcp`."
    link: /ai/mcp-catalog-and-toolkit/
    icon: box
@y
  - title: "MCP Catalog and Toolkit"
    description: "Connect AI tools to external services through MCP and `docker mcp`."
    link: __SUBDIR__/ai/mcp-catalog-and-toolkit/
    icon: box
@z

@x
  - title: "Docker Agent"
    description: "Build and orchestrate custom agent teams with `docker agent`."
    link: /ai/docker-agent/
    icon: code
@y
  - title: "Docker Agent"
    description: "Build and orchestrate custom agent teams with `docker agent`."
    link: __SUBDIR__/ai/docker-agent/
    icon: code
@z

@x
  - title: "Docker Skills"
    description: "Give compatible coding agents guidance for Docker tasks."
    link: /ai/skills/
    icon: book-open
@y
  - title: "Docker Skills"
    description: "Give compatible coding agents guidance for Docker tasks."
    link: __SUBDIR__/ai/skills/
    icon: book-open
@z

@x
Docker provides tools for working with AI across your development workflow.
Each tool serves a different purpose.
@y
Docker provides tools for working with AI across your development workflow.
Each tool serves a different purpose.
@z

@x
## Which tool do I need?
@y
## Which tool do I need?
@z

@x
## How these tools relate
@y
## How these tools relate
@z

@x
**Gordon** is Docker's built-in AI assistant. It helps with Docker-specific
tasks like debugging containers, writing Dockerfiles, and managing images. You
interact with it through Docker Desktop or the `docker ai` command.
@y
**Gordon** is Docker's built-in AI assistant. It helps with Docker-specific
tasks like debugging containers, writing Dockerfiles, and managing images. You
interact with it through Docker Desktop or the `docker ai` command.
@z

@x
**Docker Agent** is an open-source framework for defining teams of AI agents
in YAML. You configure agents with specific roles, models, and tools, then
run them from your terminal. Docker Agent is a general-purpose agent runtime,
not specific to Docker tasks.
@y
**Docker Agent** is an open-source framework for defining teams of AI agents
in YAML. You configure agents with specific roles, models, and tools, then
run them from your terminal. Docker Agent is a general-purpose agent runtime,
not specific to Docker tasks.
@z

@x
**Docker Skills** are Docker's official, open-source instructions for compatible
coding agents working on Docker tasks. Install them through your agent's
supported method; they can also be used by Docker Agent and agents running in
Docker Sandboxes. Browse the [Docker Skills
catalog](https://github.com/docker/skills#readme) for current guidance.
@y
**Docker Skills** are Docker's official, open-source instructions for compatible
coding agents working on Docker tasks. Install them through your agent's
supported method; they can also be used by Docker Agent and agents running in
Docker Sandboxes. Browse the [Docker Skills
catalog](https://github.com/docker/skills#readme) for current guidance.
@z

@x
Docker Sandboxes provides isolated environments for running coding agents
[locally](./ai/sandboxes/get-started.md) or
[in the cloud](./ai/sandboxes/cloud/_index.md). Sandboxes is the isolation layer;
the agents themselves are separate tools. Agent configuration and supported
features differ between local and cloud sandboxes.
@y
Docker Sandboxes provides isolated environments for running coding agents
[locally](./ai/sandboxes/get-started.md) or
[in the cloud](./ai/sandboxes/cloud/_index.md). Sandboxes is the isolation layer;
the agents themselves are separate tools. Agent configuration and supported
features differ between local and cloud sandboxes.
@z

@x
Docker Agentic Platform is an experimental service for running agents in
Docker-managed cloud sandboxes. Its web Console provides kit selection,
credentials, network policies, MCP tools, and sandbox lifecycle controls.
[Activate a subscription](./agentic-platform/signup.md) to use cloud compute,
billed on a pay-as-you-go basis.
@y
Docker Agentic Platform is an experimental service for running agents in
Docker-managed cloud sandboxes. Its web Console provides kit selection,
credentials, network policies, MCP tools, and sandbox lifecycle controls.
[Activate a subscription](./agentic-platform/signup.md) to use cloud compute,
billed on a pay-as-you-go basis.
@z

@x
**Model Runner** lets you run LLMs locally. Other tools like Docker Agent can
use Model Runner as a model provider.
@y
**Model Runner** lets you run LLMs locally. Other tools like Docker Agent can
use Model Runner as a model provider.
@z

@x
**MCP Catalog and Toolkit** manages connections between AI tools and external
services using the Model Context Protocol. Gordon, Docker Agent, and
third-party tools can all use MCP servers configured through the Toolkit.
@y
**MCP Catalog and Toolkit** manages connections between AI tools and external
services using the Model Context Protocol. Gordon, Docker Agent, and
third-party tools can all use MCP servers configured through the Toolkit.
@z
