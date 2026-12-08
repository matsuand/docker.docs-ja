%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

% __SUBDIR__ 対応

@x
title: Docker Sandboxes
description: Run AI coding agents in isolated environments
@y
title: Docker Sandbox
description: AI エージェントを隔離されたサンドボックス環境内で実行します。
@z

@x
keywords:
  - Docker Sandboxes
  - sbx CLI
  - AI coding agents
  - microVM
  - local sandboxes
  - cloud sandboxes
@y
keywords:
  - Docker Sandboxes
  - sbx CLI
  - AI coding agents
  - microVM
  - local sandboxes
  - cloud sandboxes
@z

@x
schema:
  type: CollectionPage
  about: sandboxes
  article: true
  itemList:
    source: grid
    name: Explore the docs
@y
schema:
  type: CollectionPage
  about: sandboxes
  article: true
  itemList:
    source: grid
    name: Explore the docs
@z

% grid:

@x
  - title: "Agents"
    description: "Choose an agent and configure it for local sandboxes."
    link: /ai/sandboxes/agents/
    icon: terminal
@y
  - title: "Agents"
    description: "Choose an agent and configure it for local sandboxes."
    link: __SUBDIR__/ai/sandboxes/agents/
    icon: terminal
@z

@x
  - title: "Workflows"
    description: "Use Git, local development tools, authentication, and automation in sandboxes."
    link: /ai/sandboxes/workflows/
    icon: code
@y
  - title: "Workflows"
    description: "Use Git, local development tools, authentication, and automation in sandboxes."
    link: __SUBDIR__/ai/sandboxes/workflows/
    icon: code
@z

@x
  - title: "Configuration"
    description: "Manage credentials, project environments, GPU passthrough, and upstream proxies."
    link: /ai/sandboxes/configuration/
    icon: settings
@y
  - title: "Configuration"
    description: "Manage credentials, project environments, GPU passthrough, and upstream proxies."
    link: __SUBDIR__/ai/sandboxes/configuration/
    icon: settings
@z

@x
  - title: "Integrations"
    description: "Connect editors and applications to a sandbox over SSH."
    link: /ai/sandboxes/integrations/
    icon: code
@y
  - title: "Integrations"
    description: "Connect editors and applications to a sandbox over SSH."
    link: __SUBDIR__/ai/sandboxes/integrations/
    icon: code
@z

@x
  - title: "MCP gateway"
    description: "Register MCP servers and connect them to sandboxed agents."
    link: /ai/sandboxes/mcp-gateway/
    icon: box
@y
  - title: "MCP gateway"
    description: "Register MCP servers and connect them to sandboxed agents."
    link: __SUBDIR__/ai/sandboxes/mcp-gateway/
    icon: box
@z

@x
  - title: "Kits"
    description: "Package tools and configuration into reusable sandbox environments."
    link: /ai/sandboxes/customize/
    icon: box
@y
  - title: "Kits"
    description: "Package tools and configuration into reusable sandbox environments."
    link: __SUBDIR__/ai/sandboxes/customize/
    icon: box
@z

@x
  - title: "Architecture"
    description: "Understand microVM isolation, workspace mounting, and networking."
    link: /ai/sandboxes/architecture/
    icon: book-open
@y
  - title: "Architecture"
    description: "Understand microVM isolation, workspace mounting, and networking."
    link: __SUBDIR__/ai/sandboxes/architecture/
    icon: book-open
@z

@x
  - title: "Security"
    description: "Review isolation, credential handling, and network policies."
    link: /ai/sandboxes/security/
    icon: settings
@y
  - title: "セキュリティ"
    description: "Review isolation, credential handling, and network policies."
    link: __SUBDIR__/ai/sandboxes/security/
    icon: settings
@z

@x
  - title: "CLI reference"
    description: "Find commands and options for the `sbx` CLI."
    link: /reference/cli/sbx/
    icon: terminal
@y
  - title: "CLI リファレンス"
    description: "Find commands and options for the `sbx` CLI."
    link: __SUBDIR__/reference/cli/sbx/
    icon: terminal
@z

@x
  - title: "Troubleshooting"
    description: "Diagnose common issues and find fixes."
    link: /ai/sandboxes/troubleshooting/
    icon: search
@y
  - title: "トラブルシューティング"
    description: "Diagnose common issues and find fixes."
    link: __SUBDIR__/ai/sandboxes/troubleshooting/
    icon: search
@z

@x
  - title: "FAQ"
    description: "Find answers about login requirements, telemetry, and other sandbox behavior."
    link: /ai/sandboxes/faq/
    icon: book-open
@y
  - title: "FAQ"
    description: "Find answers about login requirements, telemetry, and other sandbox behavior."
    link: __SUBDIR__/ai/sandboxes/faq/
    icon: book-open
@z

@x
Docker Sandboxes run AI coding agents in isolated environments on your machine
or on Docker-managed cloud infrastructure. Use the `sbx` CLI to create and
manage either kind of sandbox.
@y
Docker Sandboxes run AI coding agents in isolated environments on your machine
or on Docker-managed cloud infrastructure. Use the `sbx` CLI to create and
manage either kind of sandbox.
@z

@x
The `sbx` CLI and local sandbox compute are free to use, including for commercial
work. Cloud compute uses a
[pay-as-you-go subscription](/manuals/agentic-platform/signup.md#billing).
Model-provider charges are separate.
@y
The `sbx` CLI and local sandbox compute are free to use, including for commercial
work. Cloud compute uses a
[pay-as-you-go subscription](/manuals/agentic-platform/signup.md#billing).
Model-provider charges are separate.
@z

@x
Organization admins can
[centrally manage sandbox network, filesystem, and MCP policies](../governance/organization/_index.md),
for local sandboxes across developer machines.
Available on a separate paid subscription.
@y
Organization admins can
[centrally manage sandbox network, filesystem, and MCP policies](../governance/organization/_index.md),
for local sandboxes across developer machines.
Available on a separate paid subscription.
@z

@x
## Get started
@y
## Get started
@z

@x
[Install the `sbx` CLI](install.md) and sign in, then choose where to run your
agent:
@y
[Install the `sbx` CLI](install.md) and sign in, then choose where to run your
agent:
@z

@x
| Environment | Use it for | Start here |
| --- | --- | --- |
| Local sandboxes | Work with files and supported hardware on your machine | [Get started locally](get-started.md) |
| Cloud sandboxes | Run on Docker-managed compute without local virtualization | [Get started in the cloud](cloud/_index.md#get-started) |
@y
| Environment | Use it for | Start here |
| --- | --- | --- |
| Local sandboxes | Work with files and supported hardware on your machine | [Get started locally](get-started.md) |
| Cloud sandboxes | Run on Docker-managed compute without local virtualization | [Get started in the cloud](cloud/_index.md#get-started) |
@z

@x
The two environments have separate credentials, network policies, and lifecycle
controls. See [Compare local and cloud sandboxes](cloud/local-vs-cloud.md)
before adapting a workflow.
@y
The two environments have separate credentials, network policies, and lifecycle
controls. See [Compare local and cloud sandboxes](cloud/local-vs-cloud.md)
before adapting a workflow.
@z

@x
To create and manage cloud sandboxes from your application, see
[Sandboxes API and SDK](../sandboxes-api/_index.md).
@y
To create and manage cloud sandboxes from your application, see
[Sandboxes API and SDK](../sandboxes-api/_index.md).
@z

@x
## Explore the docs
@y
## Explore the docs
@z

@x
The following guides describe local sandbox workflows. For cloud workflows,
see [Cloud sandboxes](cloud/).
@y
The following guides describe local sandbox workflows. For cloud workflows,
see [Cloud sandboxes](cloud/).
@z

@x
## Feedback
@y
## Feedback
@z

@x
Your feedback shapes what gets built next. If you run into a bug, hit a
missing feature, or have a suggestion, open an issue at
[github.com/docker/sbx-releases/issues](https://github.com/docker/sbx-releases/issues).
@y
Your feedback shapes what gets built next. If you run into a bug, hit a
missing feature, or have a suggestion, open an issue at
[github.com/docker/sbx-releases/issues](https://github.com/docker/sbx-releases/issues).
@z
