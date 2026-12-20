%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Review audit insights
linkTitle: Review insights
@y
title: Review audit insights
linkTitle: Review insights
@z

@x
description: Review trends, coverage gaps, and agent activity across your organization's Docker AI Governance audit records.
keywords: docker sandboxes, audit insights, audit logs, AI Governance, deny rate, policy coverage, agent activity
@y
description: Review trends, coverage gaps, and agent activity across your organization's Docker AI Governance audit records.
keywords: docker sandboxes, audit insights, audit logs, AI Governance, deny rate, policy coverage, agent activity
@z

@x
{{< summary-bar feature_name="AI Governance" >}}
@y
{{< summary-bar feature_name="AI Governance" >}}
@z

@x
[Audit events](view-export.md) show you each policy decision one at a time.
Insights steps back and summarizes those decisions across your organization.
It shows how much activity your policies evaluate, how much of it they deny,
which agents your developers use, and which destinations and paths still need
a policy. Use it to find coverage gaps and decide which policies to add or
change, then turn to audit events when you need the details of a single
request.
@y
[Audit events](view-export.md) show you each policy decision one at a time.
Insights steps back and summarizes those decisions across your organization.
It shows how much activity your policies evaluate, how much of it they deny,
which agents your developers use, and which destinations and paths still need
a policy. Use it to find coverage gaps and decide which policies to add or
change, then turn to audit events when you need the details of a single
request.
@z

@x
## Before you begin
@y
## Before you begin
@z

@x
- [Cloud delivery](configure.md) must be turned on for your organization.
  Insights is built from records delivered to Docker Cloud, not records
  written to local disk.
- You need organization owner access, or a
  [custom role](/manuals/security/roles-and-permissions/custom-roles/_index.md)
  with AI Governance audit permissions.
@y
- [Cloud delivery](configure.md) must be turned on for your organization.
  Insights is built from records delivered to Docker Cloud, not records
  written to local disk.
- You need organization owner access, or a
  [custom role](/manuals/security/roles-and-permissions/custom-roles/_index.md)
  with AI Governance audit permissions.
@z

@x
## View insights
@y
## View insights
@z

@x
1. Sign in to [Docker Home](https://app.docker.com) and select your
   organization.
1. Go to **AI Platform** > **Audit logs**.
1. Open **Insights**.
@y
1. Sign in to [Docker Home](https://app.docker.com) and select your
   organization.
1. Go to **AI Platform** > **Audit logs**.
1. Open **Insights**.
@z

@x
Insights counts network and filesystem events, because those are the two kinds
of requests that organization policies decide. Like audit events, it covers
only developers your organization governs. For details, see
[What audit logs record](_index.md#what-audit-logs-record).
@y
Insights counts network and filesystem events, because those are the two kinds
of requests that organization policies decide. Like audit events, it covers
only developers your organization governs. For details, see
[What audit logs record](_index.md#what-audit-logs-record).
@z

@x
### Data freshness and date range
@y
### Data freshness and date range
@z

@x
Docker refreshes Insights about every three hours. The page shows when the
source data was last updated and which dates have insights available. If your
organization recently started sending audit records to Docker Cloud, the page
stays empty until Docker generates insights for the first time.
@y
Docker refreshes Insights about every three hours. The page shows when the
source data was last updated and which dates have insights available. If your
organization recently started sending audit records to Docker Cloud, the page
stays empty until Docker generates insights for the first time.
@z

@x
By default, Insights shows the last 7 days. You can choose a range of up to 30
days from anywhere in the last 90 days. All dates are in UTC.
@y
By default, Insights shows the last 7 days. You can choose a range of up to 30
days from anywhere in the last 90 days. All dates are in UTC.
@z

@x
## Activity and enforcement
@y
## Activity and enforcement
@z

@x
Whichever tab you open, the page starts with the same summary of the selected
date range. These tiles show how much activity your policies saw and how much
of it they stopped:
@y
Whichever tab you open, the page starts with the same summary of the selected
date range. These tiles show how much activity your policies saw and how much
of it they stopped:
@z

@x
| Tile           | Description                                                                                                                                                            |
| -------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Observed users | Distinct users whose network or filesystem activity a policy evaluated. A governed user appears here only after their sandboxes make a request that a policy evaluates. |
| Events allowed | Network and filesystem events that a policy allowed.                                                                                                                   |
| Events denied  | Network and filesystem events that a policy denied.                                                                                                                    |
| Deny rate      | Denied events as a percentage of all evaluated events. A dash means no events were evaluated in the range, which isn't the same as 0%.                                  |
| Named agents   | Distinct AI agents seen in the range. The tile also shows the share of events that arrived without an agent.                                                           |
{aria-label="Activity and enforcement summary tiles"}
@y
| Tile           | Description                                                                                                                                                            |
| -------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Observed users | Distinct users whose network or filesystem activity a policy evaluated. A governed user appears here only after their sandboxes make a request that a policy evaluates. |
| Events allowed | Network and filesystem events that a policy allowed.                                                                                                                   |
| Events denied  | Network and filesystem events that a policy denied.                                                                                                                    |
| Deny rate      | Denied events as a percentage of all evaluated events. A dash means no events were evaluated in the range, which isn't the same as 0%.                                  |
| Named agents   | Distinct AI agents seen in the range. The tile also shows the share of events that arrived without an agent.                                                           |
{aria-label="Activity and enforcement summary tiles"}
@z

@x
Most denials happen because no policy covers the request, not because a rule
explicitly denies it. The following tabs help you find those requests
and decide what to do about them.
@y
Most denials happen because no policy covers the request, not because a rule
explicitly denies it. The following tabs help you find those requests
and decide what to do about them.
@z

@x
## Insights tabs
@y
## Insights tabs
@z

@x
Each tab answers a different question. **Overview** shows what to act on
first, **Inventory** shows which agents are behind the activity, and
**Network** and **Filesystem** let you look up a specific destination or path.
@y
Each tab answers a different question. **Overview** shows what to act on
first, **Inventory** shows which agents are behind the activity, and
**Network** and **Filesystem** let you look up a specific destination or path.
@z

@x
### Overview
@y
### Overview
@z

@x
The **Overview** tab shows whether enforcement is changing over time and what
to act on first.
@y
The **Overview** tab shows whether enforcement is changing over time and what
to act on first.
@z

@x
**Enforcement trend** charts allowed and denied events for each day, in an
**Area** or **Bar** view. Use it to spot when denials start to rise or fall.
@y
**Enforcement trend** charts allowed and denied events for each day, in an
**Area** or **Bar** view. Use it to spot when denials start to rise or fall.
@z

@x
**What needs your attention** turns those denials into a list of decisions to
make. It ranks the network destinations and filesystem paths that no policy
covers by the number of denials. Organization policy is default deny, so each
of these requests was blocked even though no rule targeted it, and each one
still needs an explicit decision. Denials from explicit rules aren't on this
list, because a rule already decided them. To act on a row, select
**Review network policies** or **Review filesystem policies** to open the
matching policy page.
@y
**What needs your attention** turns those denials into a list of decisions to
make. It ranks the network destinations and filesystem paths that no policy
covers by the number of denials. Organization policy is default deny, so each
of these requests was blocked even though no rule targeted it, and each one
still needs an explicit decision. Denials from explicit rules aren't on this
list, because a rule already decided them. To act on a row, select
**Review network policies** or **Review filesystem policies** to open the
matching policy page.
@z

@x
### Inventory
@y
### Inventory
@z

@x
Before you decide what to allow, it helps to know which agents your developers
use. The **Inventory** tab answers that question with three cards.
@y
Before you decide what to allow, it helps to know which agents your developers
use. The **Inventory** tab answers that question with three cards.
@z

@x
**Inventory summary** shows the overall picture: the number of named agents
seen in the period, how many of them are new, and the number of runtimes in
use. An agent counts as new when its first day in the retained 90 days falls
inside the period.
@y
**Inventory summary** shows the overall picture: the number of named agents
seen in the period, how many of them are new, and the number of runtimes in
use. An agent counts as new when its first day in the retained 90 days falls
inside the period.
@z

@x
**Agent inventory** breaks that picture down with one row for each agent. Each
row shows the agent's runtime, when it was first and last seen, its events,
its users, and its deny rates for network egress and filesystem access. Each
deny rate covers only that agent's events of that type, so you can see whether
an agent runs into network policies, filesystem policies, or both. A **New**
label marks an agent that first appeared in the period, and activity with no
agent name is grouped in one **(unattributed)** row.
@y
**Agent inventory** breaks that picture down with one row for each agent. Each
row shows the agent's runtime, when it was first and last seen, its events,
its users, and its deny rates for network egress and filesystem access. Each
deny rate covers only that agent's events of that type, so you can see whether
an agent runs into network policies, filesystem policies, or both. A **New**
label marks an agent that first appeared in the period, and activity with no
agent name is grouped in one **(unattributed)** row.
@z

@x
A row is an agent name as the client reported it, not a running copy of the
agent. Every developer who uses the same agent adds to the same row. If one
tool reports two different names, it appears in two rows.
@y
A row is an agent name as the client reported it, not a running copy of the
agent. Every developer who uses the same agent adds to the same row. If one
tool reports two different names, it appears in two rows.
@z

@x
**Where agents run** shows the same activity from the runtime side. It lists
each runtime and version with the number of hosts and named agents on it.
@y
**Where agents run** shows the same activity from the runtime side. It lists
each runtime and version with the number of hosts and named agents on it.
@z

@x
Until a card has data to show, it displays a **Needs data** badge.
@y
Until a card has data to show, it displays a **Needs data** badge.
@z

@x
### Network
@y
### Network
@z

@x
When you need to check a specific destination, use the **Network** tab. It
lists denied network destinations with their allowed and denied event counts,
deny rate, and the number of users denied at least once. Unlike
**What needs your attention**, it includes every denial, whether a rule denied
the request or no policy covered it. When you're ready to change what
sandboxes can reach, select **Review network policies**. For more details, see
[Network policies](../policies/network.md).
@y
When you need to check a specific destination, use the **Network** tab. It
lists denied network destinations with their allowed and denied event counts,
deny rate, and the number of users denied at least once. Unlike
**What needs your attention**, it includes every denial, whether a rule denied
the request or no policy covered it. When you're ready to change what
sandboxes can reach, select **Review network policies**. For more details, see
[Network policies](../policies/network.md).
@z

@x
### Filesystem
@y
### Filesystem
@z

@x
The **Filesystem** tab does the same for filesystem paths, with the same
columns as the **Network** tab. To change which paths developers can mount,
select **Review filesystem policies**. For more details, see
[Filesystem policies](../policies/filesystem.md).
@y
The **Filesystem** tab does the same for filesystem paths, with the same
columns as the **Network** tab. To change which paths developers can mount,
select **Review filesystem policies**. For more details, see
[Filesystem policies](../policies/filesystem.md).
@z
