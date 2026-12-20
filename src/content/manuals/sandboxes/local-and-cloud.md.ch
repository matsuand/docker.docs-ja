%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Local and cloud sandboxes
description: Choose where to run a Docker Sandbox based on the files, tools, and compute your agent needs.
keywords: docker sandboxes, local sandbox, cloud sandbox, workspace, compute
@y
title: Local and cloud sandboxes
description: Choose where to run a Docker Sandbox based on the files, tools, and compute your agent needs.
keywords: docker sandboxes, local sandbox, cloud sandbox, workspace, compute
@z

@x
A local sandbox runs on your computer. A cloud sandbox runs on
Docker-managed infrastructure and can keep working when your computer is
offline. The CLI works in both environments. The web console can open
cloud sandboxes, including ones you created with the CLI.
@y
A local sandbox runs on your computer. A cloud sandbox runs on
Docker-managed infrastructure and can keep working when your computer is
offline. The CLI works in both environments. The web console can open
cloud sandboxes, including ones you created with the CLI.
@z

@x
## Choose where to run
@y
## Choose where to run
@z

@x
A local sandbox can [share a directory](workspaces.md) with your computer,
so changes the agent makes appear in your editor. You can also share supported hardware such as a GPU or a USB
device. Docker doesn't meter compute on your machine.
@y
A local sandbox can [share a directory](workspaces.md) with your computer,
so changes the agent makes appear in your editor. You can also share supported hardware such as a GPU or a USB
device. Docker doesn't meter compute on your machine.
@z

@x
A cloud sandbox has its own filesystem. Clone your repository there or copy
in the files you want the agent to work on.
@y
A cloud sandbox has its own filesystem. Clone your repository there or copy
in the files you want the agent to work on.
@z

@x
| Resource | Local | Cloud |
| --- | --- | --- |
| Compute | Uses your machine's CPU and memory | Uses a [cloud compute size and platform](/manuals/sandboxes-cli/cloud/usage.md#choose-resources-and-platform) available to your account |
| Published services | Accessible through a port on your host | Accessible through a public HTTPS URL |
| [Managed secrets](credentials/storage.md) | The CLI reads from the local secret store | The CLI reads from the cloud secret store. The web console has its own saved secrets. |
| [Outbound network access](network-access.md) | Starts with the rules on your machine | Uses the cloud account and sandbox policies |
| [Model Context Protocol (MCP) tools](mcp-tools.md) | Use servers registered on your machine | Select servers at launch in the CLI or web console |
@y
| Resource | Local | Cloud |
| --- | --- | --- |
| Compute | Uses your machine's CPU and memory | Uses a [cloud compute size and platform](/manuals/sandboxes-cli/cloud/usage.md#choose-resources-and-platform) available to your account |
| Published services | Accessible through a port on your host | Accessible through a public HTTPS URL |
| [Managed secrets](credentials/storage.md) | The CLI reads from the local secret store | The CLI reads from the cloud secret store. The web console has its own saved secrets. |
| [Outbound network access](network-access.md) | Starts with the rules on your machine | Uses the cloud account and sandbox policies |
| [Model Context Protocol (MCP) tools](mcp-tools.md) | Use servers registered on your machine | Select servers at launch in the CLI or web console |
@z

@x
If you already have a local CLI workflow, see [Adapt a local launch](/manuals/sandboxes-cli/cloud/usage.md#adapt-a-local-launch)
for the options to change when running it in the cloud.
@y
If you already have a local CLI workflow, see [Adapt a local launch](/manuals/sandboxes-cli/cloud/usage.md#adapt-a-local-launch)
for the options to change when running it in the cloud.
@z

@x
## Choose cloud compute
@y
## Choose cloud compute
@z

@x
Choose a size that has enough CPU and memory for your workload. On both
sbx flex and sbx +, pay-as-you-go sizes are billed by size and runtime.
With sbx +, you can also select the included type for one sandbox per
account at no extra compute charge. If your kit needs more resources,
choose a larger size. See [Sandbox compute](/manuals/subscription-billing/plans/docker-sandboxes.md#sandbox-compute).
@y
Choose a size that has enough CPU and memory for your workload. On both
sbx flex and sbx +, pay-as-you-go sizes are billed by size and runtime.
With sbx +, you can also select the included type for one sandbox per
account at no extra compute charge. If your kit needs more resources,
choose a larger size. See [Sandbox compute](/manuals/subscription-billing/plans/docker-sandboxes.md#sandbox-compute).
@z

@x
With the [CLI](/manuals/sandboxes-cli/cloud/lifetimes.md), the included sandbox
starts without a deadline and pay-as-you-go sandboxes default to one hour.
The [web console](/manuals/sandboxes-web/sandboxes.md#choose-a-lifetime)
defaults to one hour for all sizes. You can choose a different
[lifetime](lifecycle.md#sandbox-lifetimes) when you create the sandbox.
@y
With the [CLI](/manuals/sandboxes-cli/cloud/lifetimes.md), the included sandbox
starts without a deadline and pay-as-you-go sandboxes default to one hour.
The [web console](/manuals/sandboxes-web/sandboxes.md#choose-a-lifetime)
defaults to one hour for all sizes. You can choose a different
[lifetime](lifecycle.md#sandbox-lifetimes) when you create the sandbox.
@z

@x
To use Docker AI Models on included compute, [launch from the web console](get-started.md#use-your-included-sandbox).
For available sizes and kit restrictions in the CLI, see
[Choose resources and platform](/manuals/sandboxes-cli/cloud/usage.md#choose-resources-and-platform).
@y
To use Docker AI Models on included compute, [launch from the web console](get-started.md#use-your-included-sandbox).
For available sizes and kit restrictions in the CLI, see
[Choose resources and platform](/manuals/sandboxes-cli/cloud/usage.md#choose-resources-and-platform).
@z

@x
## Continue work in another environment
@y
## Continue work in another environment
@z

@x
Starting a sandbox from the same kit gives you a fresh environment. To keep
the tools you've installed and the files saved inside an existing sandbox,
[move its filesystem between local and cloud](local-handoff.md).
@y
Starting a sandbox from the same kit gives you a fresh environment. To keep
the tools you've installed and the files saved inside an existing sandbox,
[move its filesystem between local and cloud](local-handoff.md).
@z

@x
To leave work and return to the same sandbox, see [Sandbox lifecycle](lifecycle.md).
@y
To leave work and return to the same sandbox, see [Sandbox lifecycle](lifecycle.md).
@z
