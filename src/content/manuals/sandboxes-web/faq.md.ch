%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Docker Sandboxes web console FAQ
linkTitle: FAQ
description: Find answers about the web console launcher, kit availability, network policies, and cloud data retention.
keywords: docker sandboxes, faq, agents, kits, launcher, policies, logs, telemetry, snapshots, data retention
@y
title: Docker Sandboxes web console FAQ
linkTitle: FAQ
description: Find answers about the web console launcher, kit availability, network policies, and cloud data retention.
keywords: docker sandboxes, faq, agents, kits, launcher, policies, logs, telemetry, snapshots, data retention
@z

@x
For plans, account access, and team use, see the
[Docker Sandboxes FAQ](/manuals/sandboxes/faq.md).
@y
For plans, account access, and team use, see the
[Docker Sandboxes FAQ](/manuals/sandboxes/faq.md).
@z

@x
{{% question title="Can I use private kits?" %}}
@y
{{% question title="Can I use private kits?" %}}
@z

@x
You can run private Docker Hub kits using the Docker Sandboxes CLI. Launching
a kit from the console requires both the kit and its base image to be public.
The **Kits** page provides the CLI command to copy.
@y
You can run private Docker Hub kits using the Docker Sandboxes CLI. Launching
a kit from the console requires both the kit and its base image to be public.
The **Kits** page provides the CLI command to copy.
@z

@x
To access private GitHub repositories from inside a sandbox, use a
[GitHub credential](secrets.md#github-credential).
@y
To access private GitHub repositories from inside a sandbox, use a
[GitHub credential](secrets.md#github-credential).
@z

@x
{{% /question %}}
@y
{{% /question %}}
@z

@x
{{% question title="Why are these network policies selected in the launcher?" %}}
@y
{{% question title="Why are these network policies selected in the launcher?" %}}
@z

@x
The launcher remembers the policies you selected for your last launch in
this browser. When there are no saved selections, it selects your account's
**Always applied** policies. You can change optional selections before
launching. To change a required selection, update the policy on the
[Policies page](policies.md).
@y
The launcher remembers the policies you selected for your last launch in
this browser. When there are no saved selections, it selects your account's
**Always applied** policies. You can change optional selections before
launching. To change a required selection, update the policy on the
[Policies page](policies.md).
@z

@x
Your kit can also grant network access. See [Outbound network access](/manuals/sandboxes/network-access.md)
for how the rules work together. If a service requires a credential,
[select its secret](secrets.md) when you launch.
@y
Your kit can also grant network access. See [Outbound network access](/manuals/sandboxes/network-access.md)
for how the rules work together. If a service requires a credential,
[select its secret](secrets.md) when you launch.
@z

@x
{{% /question %}}
@y
{{% /question %}}
@z

@x
{{% question title="How long does the cloud service retain logs and telemetry?" %}}
@y
{{% question title="How long does the cloud service retain logs and telemetry?" %}}
@z

@x
Service logs are kept for 31 days and raw telemetry for 12 months.
@y
Service logs are kept for 31 days and raw telemetry for 12 months.
@z

@x
{{% /question %}}
@y
{{% /question %}}
@z

@x
{{% question title="How long is a paused sandbox snapshot kept?" %}}
@y
{{% question title="How long is a paused sandbox snapshot kept?" %}}
@z

@x
The snapshot saved when you pause a cloud sandbox is deleted after seven
days of non-use. Before leaving work you need to keep, [copy your files
out of the sandbox](sandboxes.md#source-code-and-files).
@y
The snapshot saved when you pause a cloud sandbox is deleted after seven
days of non-use. Before leaving work you need to keep, [copy your files
out of the sandbox](sandboxes.md#source-code-and-files).
@z

@x
{{% /question %}}
@y
{{% /question %}}
@z
