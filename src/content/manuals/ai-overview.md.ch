%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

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
keywords: docker, ai, gordon, docker agent, sandboxes, governance, web console, model runner, mcp
@y
keywords: docker, ai, gordon, docker agent, sandboxes, governance, web console, model runner, mcp
@z

% grid:

@x
  - title: "Docker Sandboxes"
    description: "Run coding agents in isolation on your computer or in the cloud."
    link: /sandboxes/
    icon: terminal
@y
  - title: "Docker Sandboxes"
    description: "Run coding agents in isolation on your computer or in the cloud."
    link: __SUBDIR__/sandboxes/
    icon: terminal
@z

@x
  - title: "Sandboxes API and SDK"
    description: "Create and manage local and cloud sandboxes from your applications."
    link: /sandboxes-api/
    icon: code
@y
  - title: "Sandboxes API and SDK"
    description: "Create and manage local and cloud sandboxes from your applications."
    link: __SUBDIR__/sandboxes-api/
    icon: code
@z

@x
  - title: "AI governance"
    description: "Control sandbox access and audit actions with `sbx policy` and Docker Home."
    link: /ai-governance/
    icon: settings
@y
  - title: "AI governance"
    description: "Control sandbox access and audit actions with `sbx policy` and Docker Home."
    link: __SUBDIR__/ai-governance/
    icon: settings
@z

@x
  - title: "Docker Sandboxes web console"
    description: "Launch a cloud sandbox and work with your agent in the browser."
    link: /sandboxes-web/
    icon: cloud
@y
  - title: "Docker Sandboxes web console"
    description: "Launch a cloud sandbox and work with your agent in the browser."
    link: __SUBDIR__/sandboxes-web/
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
{{< grid >}}
@y
{{< grid >}}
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
[locally](./sandboxes-cli/get-started.md) or
[in the cloud](./sandboxes-cli/cloud/_index.md). For a supported coding agent,
use your own model provider or [Docker AI Models](./sandboxes/models.md)
with your Docker account's prepaid inference balance. Agent configuration and supported
features differ between local and cloud sandboxes.
@y
Docker Sandboxes provides isolated environments for running coding agents
[locally](./sandboxes-cli/get-started.md) or
[in the cloud](./sandboxes-cli/cloud/_index.md). For a supported coding agent,
use your own model provider or [Docker AI Models](./sandboxes/models.md)
with your Docker account's prepaid inference balance. Agent configuration and supported
features differ between local and cloud sandboxes.
@z

@x
In the [Docker Sandboxes web console](/manuals/sandboxes-web/_index.md),
you can launch a cloud sandbox, configure its tools and network access, and
work in its terminal. The same [Docker Sandboxes plan](/manuals/sandboxes-web/signup.md#choose-a-plan)
covers cloud compute and Docker inference in the CLI and the web console.
@y
In the [Docker Sandboxes web console](/manuals/sandboxes-web/_index.md),
you can launch a cloud sandbox, configure its tools and network access, and
work in its terminal. The same [Docker Sandboxes plan](/manuals/sandboxes-web/signup.md#choose-a-plan)
covers cloud compute and Docker inference in the CLI and the web console.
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
