%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

% .md リンクへの (no slash) 対応

@x
title: AI governance
@y
title: AI governance
@z

@x
description: Control what sandboxes can access, from local developer rules to org-wide enforcement.
keywords: docker sandboxes, governance, policy, network access, filesystem access, mcp policy, organization policy
@y
description: Control what sandboxes can access, from local developer rules to org-wide enforcement.
keywords: docker sandboxes, governance, policy, network access, filesystem access, mcp policy, organization policy
@z

@x
  - title: "Local policy"
    description: "Control which network destinations sandboxes on your machine can reach."
    link: /ai/governance/local/
    icon: settings
@y
  - title: "Local policy"
    description: "Control which network destinations sandboxes on your machine can reach."
    link: __SUBDIR__/ai/governance/local/
    icon: settings
@z

@x
  - title: "Organization governance"
    description: "Manage sandbox policies, audit logs, and licenses for your organization."
    link: /ai/governance/organization/
    icon: settings
@y
  - title: "Organization governance"
    description: "Manage sandbox policies, audit logs, and licenses for your organization."
    link: __SUBDIR__/ai/governance/organization/
    icon: settings
@z

@x
  - title: "Troubleshooting"
    description: "Diagnose governance and policy issues."
    link: /ai/governance/troubleshooting/
    icon: search
@y
  - title: "トラブルシューティング"
    description: "Diagnose governance and policy issues."
    link: __SUBDIR__/ai/governance/troubleshooting/
    icon: search
@z

@x
  - title: CLI reference
    description: Find `sbx policy` commands and options for managing local sandbox network rules.
    icon: terminal
    link: /reference/cli/sbx/policy/
@y
  - title: CLI リファレンス
    description: Find `sbx policy` commands and options for managing local sandbox network rules.
    icon: terminal
    link: __SUBDIR__/reference/cli/sbx/policy/
@z

@x
Agents in [Docker Sandboxes](../sandboxes/_index.md) work on their own. They
install packages, call APIs, and use tools without asking you first.
Governance lets an agent work freely within rules that limit what it can
access. The rules are enforced outside the sandbox, so the agent can't change or
bypass them. They come from three sources: your local policy, the kits your
sandboxes use, and your organization.
@y
Agents in [Docker Sandboxes](../sandboxes/_index.md) work on their own. They
install packages, call APIs, and use tools without asking you first.
Governance lets an agent work freely within rules that limit what it can
access. The rules are enforced outside the sandbox, so the agent can't change or
bypass them. They come from three sources: your local policy, the kits your
sandboxes use, and your organization.
@z

@x
> [!NOTE]
> This section covers sandboxes that run on your machine. Cloud sandboxes use
> the same kinds of allow and deny rules, but they don't use local policy or
> organization policy. They use
> [cloud network policy](../sandboxes/cloud/network-policy.md), which is stored in your
> Docker account and managed with `sbx --cloud policy` or in the Docker Agentic
> Platform [Console](/manuals/agentic-platform/policies.md).
@y
> [!NOTE]
> This section covers sandboxes that run on your machine. Cloud sandboxes use
> the same kinds of allow and deny rules, but they don't use local policy or
> organization policy. They use
> [cloud network policy](../sandboxes/cloud/network-policy.md), which is stored in your
> Docker account and managed with `sbx --cloud policy` or in the Docker Agentic
> Platform [Console](manuals/agentic-platform/policies.md).
@z

@x
## Where the rules come from
@y
## Where the rules come from
@z

@x
You set your local policy and choose which kits your sandboxes use. Your
organization's administrators set its organization policies.
@y
You set your local policy and choose which kits your sandboxes use. Your
organization's administrators set its organization policies.
@z

@x
### Local policy and kits
@y
### Local policy and kits
@z

@x
With [local policy](local/_index.md), you decide which network destinations
your sandboxes can reach. You start from a preset, then use `sbx policy` to
allow what your work needs and block what sandboxes shouldn't reach.
@y
With [local policy](local/_index.md), you decide which network destinations
your sandboxes can reach. You start from a preset, then use `sbx policy` to
allow what your work needs and block what sandboxes shouldn't reach.
@z

@x
[Kits](../sandboxes/customize/use-kits.md), including the built-in agent kits,
bring rules of their own. Whoever authors a kit defines the rules its agent
needs, such as access to the agent's API, and the rules come with the kit
whether you build it yourself or pull it from a registry or Git repository.
They apply only to the sandboxes that use the kit.
@y
[Kits](../sandboxes/customize/use-kits.md), including the built-in agent kits,
bring rules of their own. Whoever authors a kit defines the rules its agent
needs, such as access to the agent's API, and the rules come with the kit
whether you build it yourself or pull it from a registry or Git repository.
They apply only to the sandboxes that use the kit.
@z

@x
### Organization governance
@y
### Organization governance
@z

@x
If your organization has an
[AI Governance plan](/manuals/subscription-billing/plans/ai-governance.md),
administrators set rules centrally with
[organization governance](organization/_index.md). Their policies apply to the
sandboxes of licensed members and go beyond the network, controlling which
host paths sandboxes can mount and which MCP servers they can use.
Administrators then review the decisions those policies make in audit logs.
@y
If your organization has an
[AI Governance plan](manuals/subscription-billing/plans/ai-governance.md),
administrators set rules centrally with
[organization governance](organization/_index.md). Their policies apply to the
sandboxes of licensed members and go beyond the network, controlling which
host paths sandboxes can mount and which MCP servers they can use.
Administrators then review the decisions those policies make in audit logs.
@z

@x
## Get started
@y
## Get started
@z

@x
If you're a developer, start with
[Try out local policy](local/try-it-out.md), an example that allows and blocks
destinations for one sandbox.
@y
If you're a developer, start with
[Try out local policy](local/try-it-out.md), an example that allows and blocks
destinations for one sandbox.
@z

@x
If you're an administrator, start with
[Get started with organization governance](organization/get-started.md) to set
up policies, audit logs, licenses, sign-in enforcement, and Docker Sandboxes
for your organization.
@y
If you're an administrator, start with
[Get started with organization governance](organization/get-started.md) to set
up policies, audit logs, licenses, sign-in enforcement, and Docker Sandboxes
for your organization.
@z
