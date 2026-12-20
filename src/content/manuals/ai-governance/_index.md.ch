%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: AI governance
@y
title: AI governance
@z

@x
description: Control network, filesystem, and MCP access for local sandboxes. Manage organization-wide policies and review audit logs.
keywords: docker sandboxes, governance, policy, network access, filesystem access, mcp policy, organization policy
@y
description: Control network, filesystem, and MCP access for local sandboxes. Manage organization-wide policies and review audit logs.
keywords: docker sandboxes, governance, policy, network access, filesystem access, mcp policy, organization policy
@z

% grid:

@x
  - title: "Local policy"
    description: "Control which network destinations sandboxes on your machine can reach."
    link: /ai-governance/local/
    icon: settings
@y
  - title: "Local policy"
    description: "Control which network destinations sandboxes on your machine can reach."
    link: __SUBDIR__/ai-governance/local/
    icon: settings
@z

@x
  - title: "Organization governance"
    description: "Manage sandbox policies, audit logs, and licenses for your organization."
    link: /ai-governance/organization/
    icon: settings
@y
  - title: "Organization governance"
    description: "Manage sandbox policies, audit logs, and licenses for your organization."
    link: __SUBDIR__/ai-governance/organization/
    icon: settings
@z

@x
  - title: "Troubleshooting"
    description: "Diagnose governance and policy issues."
    link: /ai-governance/troubleshooting/
    icon: search
@y
  - title: "Troubleshooting"
    description: "Diagnose governance and policy issues."
    link: __SUBDIR__/ai-governance/troubleshooting/
    icon: search
@z

@x
  - title: CLI reference
    description: Find `sbx policy` commands and options for managing local sandbox network rules.
    icon: terminal
    link: /reference/cli/sbx/policy/
@y
  - title: CLI reference
    description: Find `sbx policy` commands and options for managing local sandbox network rules.
    icon: terminal
    link: __SUBDIR__/reference/cli/sbx/policy/
@z

@x
Use AI governance to set access rules for local sandboxes across your
organization. Administrators can control which services agents can reach,
which host directories sandboxes can mount, and which MCP servers agents can use.
Developers can also set network rules for sandboxes on their own machines.
@y
Use AI governance to set access rules for local sandboxes across your
organization. Administrators can control which services agents can reach,
which host directories sandboxes can mount, and which MCP servers agents can use.
Developers can also set network rules for sandboxes on their own machines.
@z

@x
For how a kit, a developer's rules, and account policy affect a connection
in either environment, see [Outbound network access](/manuals/sandboxes/network-access.md).
@y
For how a kit, a developer's rules, and account policy affect a connection
in either environment, see [Outbound network access](/manuals/sandboxes/network-access.md).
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

@x
## Where the rules come from
@y
## Where the rules come from
@z

@x
### Local policy and kits
@y
### Local policy and kits
@z

@x
Start with a [local network preset](local/_index.md#start-from-a-preset)
and inspect the rules supplied by your kits. If your organization enforces a
network policy, [inspect the active rules](local/inspect.md) to see which
ones apply to your sandbox.
@y
Start with a [local network preset](local/_index.md#start-from-a-preset)
and inspect the rules supplied by your kits. If your organization enforces a
network policy, [inspect the active rules](local/inspect.md) to see which
ones apply to your sandbox.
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
[organization governance](organization/_index.md). Assign policies to licensed members and review access decisions in
[organization audit logs](organization/audit/_index.md).
@y
If your organization has an
[AI Governance plan](/manuals/subscription-billing/plans/ai-governance.md),
administrators set rules centrally with
[organization governance](organization/_index.md). Assign policies to licensed members and review access decisions in
[organization audit logs](organization/audit/_index.md).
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
