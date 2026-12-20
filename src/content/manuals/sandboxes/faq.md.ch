%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Docker Sandboxes FAQ
linkTitle: FAQ
description: Answers about commercial use, Docker accounts, cloud plans, and organization governance for Docker Sandboxes.
keywords: docker sandboxes, faq, commercial use, sign in, plans, teams, governance
@y
title: Docker Sandboxes FAQ
linkTitle: FAQ
description: Answers about commercial use, Docker accounts, cloud plans, and organization governance for Docker Sandboxes.
keywords: docker sandboxes, faq, commercial use, sign in, plans, teams, governance
@z

@x
{{% question title="Is Docker Sandboxes free to use for commercial work?" %}}
@y
{{% question title="Is Docker Sandboxes free to use for commercial work?" %}}
@z

@x
The CLI and local sandbox compute are free to use for commercial work.
Cloud compute charges depend on [your plan](/manuals/subscription-billing/plans/docker-sandboxes.md)
and the sandbox size you choose. For inference, you can use your own provider
or pay for [Docker AI Models](models.md) from your prepaid balance.
@y
The CLI and local sandbox compute are free to use for commercial work.
Cloud compute charges depend on [your plan](/manuals/subscription-billing/plans/docker-sandboxes.md)
and the sandbox size you choose. For inference, you can use your own provider
or pay for [Docker AI Models](models.md) from your prepaid balance.
@z

@x
{{% /question %}}
@y
{{% /question %}}
@z

@x
{{% question title="Why do I need to sign in?" %}}
@y
{{% question title="Why do I need to sign in?" %}}
@z

@x
Your Docker account authenticates the CLI when it pulls kits and images from
Docker. In the cloud, your account identifies the sandboxes you can open
and the resources you can use. For local sandboxes managed by an organization,
sign-in also identifies which governance policies apply to you.
@y
Your Docker account authenticates the CLI when it pulls kits and images from
Docker. In the cloud, your account identifies the sandboxes you can open
and the resources you can use. For local sandboxes managed by an organization,
sign-in also identifies which governance policies apply to you.
@z

@x
{{% /question %}}
@y
{{% /question %}}
@z

@x
{{% question title="Can I use the same plan in the CLI and the web console?" %}}
@y
{{% question title="Can I use the same plan in the CLI and the web console?" %}}
@z

@x
Yes. Sign in with the same individual Docker account in both places. You
can open a cloud sandbox in the web console even if you created it with the
CLI. Your inference balance is also shared across local and cloud sandboxes.
See [Local and cloud sandboxes](local-and-cloud.md) for what you can run in
each environment.
@y
Yes. Sign in with the same individual Docker account in both places. You
can open a cloud sandbox in the web console even if you created it with the
CLI. Your inference balance is also shared across local and cloud sandboxes.
See [Local and cloud sandboxes](local-and-cloud.md) for what you can run in
each environment.
@z

@x
{{% /question %}}
@y
{{% /question %}}
@z

@x
{{% question title="Can I resume my cloud sandboxes after downgrading from sbx + to sbx flex?" %}}
@y
{{% question title="Can I resume my cloud sandboxes after downgrading from sbx + to sbx flex?" %}}
@z

@x
You can resume pay-as-you-go sandboxes on sbx flex at the same rates.
@y
You can resume pay-as-you-go sandboxes on sbx flex at the same rates.
@z

@x
If you cancel sbx +, you can use your included sandbox until the end of
the billing period. To resume it after the downgrade, you need to
resubscribe to sbx + before the
[snapshot expires](/manuals/sandboxes-web/faq.md#how-long-is-a-paused-sandbox-snapshot-kept).
If you no longer need the sandbox, you can delete it on sbx flex.
@y
If you cancel sbx +, you can use your included sandbox until the end of
the billing period. To resume it after the downgrade, you need to
resubscribe to sbx + before the
[snapshot expires](/manuals/sandboxes-web/faq.md#how-long-is-a-paused-sandbox-snapshot-kept).
If you no longer need the sandbox, you can delete it on sbx flex.
@z

@x
{{% /question %}}
@y
{{% /question %}}
@z

@x
{{% question title="Can my team share a cloud sandbox?" %}}
@y
{{% question title="Can my team share a cloud sandbox?" %}}
@z

@x
Cloud sandboxes belong to individual accounts. Each person manages their
own sandboxes, secrets, MCP connections, and network policies. To give
teammates the same tools and configuration in their own sandboxes, you can
share a [kit](kits/_index.md).
@y
Cloud sandboxes belong to individual accounts. Each person manages their
own sandboxes, secrets, MCP connections, and network policies. To give
teammates the same tools and configuration in their own sandboxes, you can
share a [kit](kits/_index.md).
@z

@x
{{% /question %}}
@y
{{% /question %}}
@z

@x
{{% question title="Can I enforce sandbox policies across my organization?" %}}
@y
{{% question title="Can I enforce sandbox policies across my organization?" %}}
@z

@x
With an organization governance subscription, administrators can manage
network, filesystem, and MCP policies for licensed members' local sandboxes.
See [Organization governance](/manuals/ai-governance/organization/_index.md)
for sign-in enforcement, policy configuration, and auditing. Cloud sandboxes
have [separate network policies](network-access.md).
@y
With an organization governance subscription, administrators can manage
network, filesystem, and MCP policies for licensed members' local sandboxes.
See [Organization governance](/manuals/ai-governance/organization/_index.md)
for sign-in enforcement, policy configuration, and auditing. Cloud sandboxes
have [separate network policies](network-access.md).
@z

@x
{{% /question %}}
@y
{{% /question %}}
@z
