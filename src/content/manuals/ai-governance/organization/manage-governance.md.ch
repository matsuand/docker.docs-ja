%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Manage AI governance
linkTitle: Manage governance
@y
title: Manage AI governance
linkTitle: Manage governance
@z

@x
description: Turn on AI governance for your organization, choose whether to audit or enforce, set a support message, and block members without a license.
keywords: docker sandboxes, AI Governance, audit only, enforce policies, support message, license, Docker Home
@y
description: Turn on AI governance for your organization, choose whether to audit or enforce, set a support message, and block members without a license.
keywords: docker sandboxes, AI Governance, audit only, enforce policies, support message, license, Docker Home
@z

@x
{{< summary-bar feature_name="AI Governance" >}}
@y
{{< summary-bar feature_name="AI Governance" >}}
@z

@x
The **Manage** page in Docker Home controls how AI governance applies to your
organization. It decides whether Docker records sandbox activity and enforces
your organization policies, what members see when a policy blocks them, and
whether members without an AI Governance license can use Docker Sandboxes.
@y
The **Manage** page in Docker Home controls how AI governance applies to your
organization. It decides whether Docker records sandbox activity and enforces
your organization policies, what members see when a policy blocks them, and
whether members without an AI Governance license can use Docker Sandboxes.
@z

@x
## Turn on AI governance
@y
## Turn on AI governance
@z

@x
With an AI Governance plan, you choose whether Docker only audits
sandbox activity across your organization or also enforces your organization
policies. Your organization policies take effect only when AI governance
enforces them. To choose how sandboxes are governed:
@y
With an AI Governance plan, you choose whether Docker only audits
sandbox activity across your organization or also enforces your organization
policies. Your organization policies take effect only when AI governance
enforces them. To choose how sandboxes are governed:
@z

@x
1. Sign in to [Docker Home](https://app.docker.com) and select your
   organization.
1. In the left-hand navigation, expand **AI Platform** and select **Manage**.
1. Select a mode:
@y
1. Sign in to [Docker Home](https://app.docker.com) and select your
   organization.
1. In the left-hand navigation, expand **AI Platform** and select **Manage**.
1. Select a mode:
@z

@x
   - **Audit only** records activity for members with an AI Governance
     license, without enforcing organization policies. Local rules on each
     machine still apply. Choose it to review what sandboxes do before
     your policies are ready.
   - **Enforce policies** records activity and enforces
     organization policies for members with an AI Governance license.
     Anything those policies don't allow is denied. Choose it when your
     policies are ready. Select **Enforce** to confirm.
@y
   - **Audit only** records activity for members with an AI Governance
     license, without enforcing organization policies. Local rules on each
     machine still apply. Choose it to review what sandboxes do before
     your policies are ready.
   - **Enforce policies** records activity and enforces
     organization policies for members with an AI Governance license.
     Anything those policies don't allow is denied. Choose it when your
     policies are ready. Select **Enforce** to confirm.
@z

@x
1. Select **Save**.
@y
1. Select **Save**.
@z

@x
Changes take effect within a few minutes. If you select
**Enforce policies** and haven't created a filesystem policy, Docker
Home warns you first, because governed developers can't use Docker Sandboxes
without one.
@y
Changes take effect within a few minutes. If you select
**Enforce policies** and haven't created a filesystem policy, Docker
Home warns you first, because governed developers can't use Docker Sandboxes
without one.
@z

@x
To review the activity Docker records, see [Audit logs](audit/_index.md).
@y
To review the activity Docker records, see [Audit logs](audit/_index.md).
@z

@x
## Configure a support message
@y
## Configure a support message
@z

@x
Organization owners can add an optional support message that appears after
the policy denial details when an organization policy blocks a sandbox action.
If you
[block members without an AI Governance license](#block-members-without-a-license),
Docker also shows the support message to those members when it blocks them
from using Docker Sandboxes. Use it to point members to an internal support
channel, ticket queue, or security contact.
@y
Organization owners can add an optional support message that appears after
the policy denial details when an organization policy blocks a sandbox action.
If you
[block members without an AI Governance license](#block-members-without-a-license),
Docker also shows the support message to those members when it blocks them
from using Docker Sandboxes. Use it to point members to an internal support
channel, ticket queue, or security contact.
@z

@x
To set the message:
@y
To set the message:
@z

@x
1. Sign in to [Docker Home](https://app.docker.com) and select your
   organization.
1. In the left-hand navigation, expand **AI Platform** and select **Manage**.
1. In **Support message**, enter up to 500 characters.
@y
1. Sign in to [Docker Home](https://app.docker.com) and select your
   organization.
1. In the left-hand navigation, expand **AI Platform** and select **Manage**.
1. In **Support message**, enter up to 500 characters.
@z

@x
   You can edit **Support message** only when **Enforce policies**
   is selected. For more details, see
   [Turn on AI governance](#turn-on-ai-governance).
1. Select **Save**.
@y
   You can edit **Support message** only when **Enforce policies**
   is selected. For more details, see
   [Turn on AI governance](#turn-on-ai-governance).
1. Select **Save**.
@z

@x
Docker shows the message only for denials caused by an organization policy,
for requests an
[approval-required policy](policies/network.md#approval-required-access) blocks, and
for members blocked because they don't have a license. If you
leave it blank, Docker shows the policy denial without additional contact text.
@y
Docker shows the message only for denials caused by an organization policy,
for requests an
[approval-required policy](policies/network.md#approval-required-access) blocks, and
for members blocked because they don't have a license. If you
leave it blank, Docker shows the policy denial without additional contact text.
@z

@x
## Block members without a license
@y
## Block members without a license
@z

@x
By default, members without an AI Governance license can keep using Docker
Sandboxes, and your organization policies don't apply to them. You can block
Docker Sandboxes for these members instead.
@y
By default, members without an AI Governance license can keep using Docker
Sandboxes, and your organization policies don't apply to them. You can block
Docker Sandboxes for these members instead.
@z

@x
To block members without a license:
@y
To block members without a license:
@z

@x
1. Sign in to [Docker Home](https://app.docker.com) and select your
   organization.
1. In the left-hand navigation, expand **AI Platform** and select **Manage**.
1. Select **Block Docker Sandboxes for members without an AI governance
   license**.
@y
1. Sign in to [Docker Home](https://app.docker.com) and select your
   organization.
1. In the left-hand navigation, expand **AI Platform** and select **Manage**.
1. Select **Block Docker Sandboxes for members without an AI governance
   license**.
@z

@x
   You can select this option only when **Enforce policies** is
   selected. For more details, see
   [Turn on AI governance](#turn-on-ai-governance).
1. Select **Block members** to confirm.
1. Select **Save**.
@y
   You can select this option only when **Enforce policies** is
   selected. For more details, see
   [Turn on AI governance](#turn-on-ai-governance).
1. Select **Block members** to confirm.
1. Select **Save**.
@z

@x
Blocked members can't use Docker Sandboxes until they hold an AI Governance
license. If
[automatic license assignment](/manuals/accounts/organization/manage/manage-licenses.md#automatic-assignment)
is on, Docker assigns a license to a member when they use Docker Sandboxes,
and blocks them only when there are no additional licenses to assign. Blocked
members see your
[support message](#configure-a-support-message), if you configured one.
@y
Blocked members can't use Docker Sandboxes until they hold an AI Governance
license. If
[automatic license assignment](/manuals/accounts/organization/manage/manage-licenses.md#automatic-assignment)
is on, Docker assigns a license to a member when they use Docker Sandboxes,
and blocks them only when there are no additional licenses to assign. Blocked
members see your
[support message](#configure-a-support-message), if you configured one.
@z
