%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Audit logs
linkTitle: Audit logs
@y
title: Audit logs
linkTitle: Audit logs
@z

@x
description: Capture, view, export, and collect structured audit records for Docker AI Governance policy decisions.
keywords: docker sandboxes, audit log, audit logging, AI Governance, policy decision, SIEM, compliance, jsonl
@y
description: Capture, view, export, and collect structured audit records for Docker AI Governance policy decisions.
keywords: docker sandboxes, audit log, audit logging, AI Governance, policy decision, SIEM, compliance, jsonl
@z

@x
{{< summary-bar feature_name="AI Governance" >}}
@y
{{< summary-bar feature_name="AI Governance" >}}
@z

@x
Your organization's policies decide what sandboxes can do. Audit logs show you
what happened: each time Docker decides a request from a sandbox in your
organization, a record captures who made the request, what it was, and what
Docker decided. You can review the records in Docker Home,
export them, forward them to your SIEM, or collect them from each machine.
@y
Your organization's policies decide what sandboxes can do. Audit logs show you
what happened: each time Docker decides a request from a sandbox in your
organization, a record captures who made the request, what it was, and what
Docker decided. You can review the records in Docker Home,
export them, forward them to your SIEM, or collect them from each machine.
@z

@x
This page explains what audit logs record, where records go, and what you can
do with them.
@y
This page explains what audit logs record, where records go, and what you can
do with them.
@z

@x
> [!NOTE]
> Audit logs cover local sandboxes, the sandboxes that run on developers'
> machines. Audit logs don't cover cloud sandboxes. For cloud network
> decisions, see
> [Cloud policy logs](../../../sandboxes-cli/cloud/network-policy.md#inspect-network-policy).
@y
> [!NOTE]
> Audit logs cover local sandboxes, the sandboxes that run on developers'
> machines. Audit logs don't cover cloud sandboxes. For cloud network
> decisions, see
> [Cloud policy logs](../../../sandboxes-cli/cloud/network-policy.md#inspect-network-policy).
@z

@x
## What audit logs record
@y
## What audit logs record
@z

@x
Audit logs cover two kinds of events from Docker Sandboxes: the policy decision
made for each request, and sandbox session lifecycle events.
@y
Audit logs cover two kinds of events from Docker Sandboxes: the policy decision
made for each request, and sandbox session lifecycle events.
@z

@x
Records contain metadata only, such as who made a request, what it targeted,
and what the policy decided. They never contain prompt content, agent output,
or parameter values. For every field a record can contain, see the
[Audit record reference](../../reference/audit-records.md).
@y
Records contain metadata only, such as who made a request, what it targeted,
and what the policy decided. They never contain prompt content, agent output,
or parameter values. For every field a record can contain, see the
[Audit record reference](../../reference/audit-records.md).
@z

@x
When AI governance is on, in either Audit only or Enforce policies,
Docker records activity for every signed-in member of your organization who
can use Docker Sandboxes and has an AI Governance license. When AI
governance is off, members don't generate records for your organization, so
they don't appear in audit events or SIEM forwarding output. For more details,
see
[Turn on AI governance](../manage-governance.md#turn-on-ai-governance).
@y
When AI governance is on, in either Audit only or Enforce policies,
Docker records activity for every signed-in member of your organization who
can use Docker Sandboxes and has an AI Governance license. When AI
governance is off, members don't generate records for your organization, so
they don't appear in audit events or SIEM forwarding output. For more details,
see
[Turn on AI governance](../manage-governance.md#turn-on-ai-governance).
@z

@x
## Delivery modes
@y
## Delivery modes
@z

@x
Docker supports two delivery modes for audit records:
@y
Docker supports two delivery modes for audit records:
@z

@x
- **Local disk**: the sandbox daemon writes JSON Lines (`.jsonl`)
  files on each host. Use this mode for host-local retention, air-gapped
  collection, or collection through your own log shipper.
- **Docker Cloud**: Docker stores audit records in Docker Cloud. Cloud
  delivery powers the hosted audit log view, CSV export, SIEM streaming, and
  the Audit Logs API.
@y
- **Local disk**: the sandbox daemon writes JSON Lines (`.jsonl`)
  files on each host. Use this mode for host-local retention, air-gapped
  collection, or collection through your own log shipper.
- **Docker Cloud**: Docker stores audit records in Docker Cloud. Cloud
  delivery powers the hosted audit log view, CSV export, SIEM streaming, and
  the Audit Logs API.
@z

@x
To choose which delivery modes your organization uses, see
[Configure audit delivery](configure.md).
@y
To choose which delivery modes your organization uses, see
[Configure audit delivery](configure.md).
@z

@x
### Where records are stored
@y
### Where records are stored
@z

@x
With local delivery, the sandbox daemon on each machine writes audit records to
its audit directory. Local files stay on the host that produced them, whether
cloud delivery is on or off.
@y
With local delivery, the sandbox daemon on each machine writes audit records to
its audit directory. Local files stay on the host that produced them, whether
cloud delivery is on or off.
@z

@x
The directory follows each operating system's convention for application logs:
@y
The directory follows each operating system's convention for application logs:
@z

@x
| OS      | Default path                                                      |
| ------- | ----------------------------------------------------------------- |
| macOS   | `~/Library/Logs/com.docker.sandboxes/sandboxes/auditkit/`         |
| Linux   | `${XDG_STATE_HOME:-~/.local/state}/sandboxes/sandboxes/auditkit/` |
| Windows | `%LOCALAPPDATA%\DockerSandboxes\sandboxes\logs\auditkit\`         |
@y
| OS      | Default path                                                      |
| ------- | ----------------------------------------------------------------- |
| macOS   | `~/Library/Logs/com.docker.sandboxes/sandboxes/auditkit/`         |
| Linux   | `${XDG_STATE_HOME:-~/.local/state}/sandboxes/sandboxes/auditkit/` |
| Windows | `%LOCALAPPDATA%\DockerSandboxes\sandboxes\logs\auditkit\`         |
@z

@x
Each file is named `audit-<utc-timestamp>-<process-uuid>-<seq>.jsonl`. The
daemon writes records to a temporary `.tmp` file first, then renames it to
`.jsonl` when it reaches a rotation threshold or shuts down cleanly. By
default, the threshold is 5 minutes, 1000 events, or 50 MiB, whichever comes
first. Collect only `.jsonl` files, because `.tmp` files are still being
written.
@y
Each file is named `audit-<utc-timestamp>-<process-uuid>-<seq>.jsonl`. The
daemon writes records to a temporary `.tmp` file first, then renames it to
`.jsonl` when it reaches a rotation threshold or shuts down cleanly. By
default, the threshold is 5 minutes, 1000 events, or 50 MiB, whichever comes
first. Collect only `.jsonl` files, because `.tmp` files are still being
written.
@z

@x
Docker Sandboxes never deletes `.jsonl` files, so retention and cleanup are up
to your log shipper or your own housekeeping.
@y
Docker Sandboxes never deletes `.jsonl` files, so retention and cleanup are up
to your log shipper or your own housekeeping.
@z

@x
## What you can do with records
@y
## What you can do with records
@z

@x
How you use audit records depends on where they go:
@y
How you use audit records depends on where they go:
@z

@x
- With cloud delivery, [review insights](insights.md) and
  [view and export events](view-export.md) in Docker Home,
  [forward them to your SIEM](siem.md), and
  [retrieve them with the Audit Logs API](api.md). Insights, the hosted view,
  CSV export, SIEM forwarding, and the API all require cloud delivery. Local
  delivery alone doesn't power them.
- With local delivery, collect the `.jsonl` files from each machine with your
  own log shipper. For more details, see
  [Collect local audit files with a log shipper](siem.md#collect-local-audit-files-with-a-log-shipper).
@y
- With cloud delivery, [review insights](insights.md) and
  [view and export events](view-export.md) in Docker Home,
  [forward them to your SIEM](siem.md), and
  [retrieve them with the Audit Logs API](api.md). Insights, the hosted view,
  CSV export, SIEM forwarding, and the API all require cloud delivery. Local
  delivery alone doesn't power them.
- With local delivery, collect the `.jsonl` files from each machine with your
  own log shipper. For more details, see
  [Collect local audit files with a log shipper](siem.md#collect-local-audit-files-with-a-log-shipper).
@z

@x
## Data handling
@y
## Data handling
@z

@x
When cloud delivery is on, Docker stores audit records in Docker
Cloud for 90 days. For legal and privacy terms that govern Docker services, see
Docker's
[Terms of Service](https://www.docker.com/legal/docker-terms-service/) and
[Privacy Policy](https://www.docker.com/legal/privacy/).
@y
When cloud delivery is on, Docker stores audit records in Docker
Cloud for 90 days. For legal and privacy terms that govern Docker services, see
Docker's
[Terms of Service](https://www.docker.com/legal/docker-terms-service/) and
[Privacy Policy](https://www.docker.com/legal/privacy/).
@z
