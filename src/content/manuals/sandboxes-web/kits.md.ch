%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Launch a kit in the web console
linkTitle: Kits
description: Browse sandbox kits, check kit formats and Docker Hub details, or launch a cloud sandbox from a public workload reference.
keywords: docker sandboxes, kits, community kits, custom kits, docker hub, sandboxes
@y
title: Launch a kit in the web console
linkTitle: Kits
description: Browse sandbox kits, check kit formats and Docker Hub details, or launch a cloud sandbox from a public workload reference.
keywords: docker sandboxes, kits, community kits, custom kits, docker hub, sandboxes
@z

@x
To launch a cloud sandbox, choose an agent or shell from **Kits** or enter
a workload reference a teammate has shared. The console requires both the
kit and its base image to be public. For private Docker Hub kits, **Kits** provides
a [CLI command](/manuals/sandboxes-cli/use-kits.md#run-a-kit) to copy.
@y
To launch a cloud sandbox, choose an agent or shell from **Kits** or enter
a workload reference a teammate has shared. The console requires both the
kit and its base image to be public. For private Docker Hub kits, **Kits** provides
a [CLI command](/manuals/sandboxes-cli/use-kits.md#run-a-kit) to copy.
@z

@x
## Browse and run a kit
@y
## Browse and run a kit
@z

@x
Kits curated by Docker include agents such as Claude Code, Codex, Antigravity,
and Hermes, as well as a Shell kit for working without a pre-installed agent.
@y
Kits curated by Docker include agents such as Claude Code, Codex, Antigravity,
and Hermes, as well as a Shell kit for working without a pre-installed agent.
@z

@x
Use the format badge to identify [v2 kits](/manuals/sandboxes/kits/kits-v2.md)
or [v3 kits](/manuals/sandboxes/kits/_index.md).
When available, Docker Hub details include the publisher, pull and star counts,
last update, architectures, and a security attestations indicator.
@y
Use the format badge to identify [v2 kits](/manuals/sandboxes/kits/kits-v2.md)
or [v3 kits](/manuals/sandboxes/kits/_index.md).
When available, Docker Hub details include the publisher, pull and star counts,
last update, architectures, and a security attestations indicator.
@z

@x
1. Open **Kits** in the console.
2. Search by name or description. If your account has custom kits enabled,
   use **v2 kits** and **v3 kits** to choose which formats to show, and select
   **Community kits** to include community results. Use pagination to browse
   additional results.
3. Select **Run** on a kit to open the sandbox launcher with that kit selected.
4. Review its credentials, network policies, tools, compute size, and
   timer, then select **Run** in the launcher to create the sandbox.
@y
1. Open **Kits** in the console.
2. Search by name or description. If your account has custom kits enabled,
   use **v2 kits** and **v3 kits** to choose which formats to show, and select
   **Community kits** to include community results. Use pagination to browse
   additional results.
3. Select **Run** on a kit to open the sandbox launcher with that kit selected.
4. Review its credentials, network policies, tools, compute size, and
   timer, then select **Run** in the launcher to create the sandbox.
@z

@x
Use a kit's Hub link to open its repository on Docker Hub. For the launch steps,
see [Launch a coding agent in the web console](start.md).
@y
Use a kit's Hub link to open its repository on Docker Hub. For the launch steps,
see [Launch a coding agent in the web console](start.md).
@z

@x
## Run a kit by reference
@y
## Run a kit by reference
@z

@x
Use the tagged workload reference from the publisher. A mixin alone has no
workload to start. If you need a workload and several mixins, ask the author
to publish them as one [kit set](/manuals/sandboxes/kits/_index.md#kit-sets).
@y
Use the tagged workload reference from the publisher. A mixin alone has no
workload to start. If you need a workload and several mixins, ask the author
to publish them as one [kit set](/manuals/sandboxes/kits/_index.md#kit-sets).
@z

@x
1. Open **New** and open the kit picker.
2. Select **add a public kit**.
3. Enter the kit's registry reference, such as `docker.io/myorg/my-kit:1.0.0`. You can omit
   the `docker.io/` prefix for Docker Hub references.
4. Wait for the kit's name and supported credentials to appear. If you see an
   error, check the reference and confirm that both the kit and base image are public.
5. Configure the sandbox and select **Run**.
@y
1. Open **New** and open the kit picker.
2. Select **add a public kit**.
3. Enter the kit's registry reference, such as `docker.io/myorg/my-kit:1.0.0`. You can omit
   the `docker.io/` prefix for Docker Hub references.
4. Wait for the kit's name and supported credentials to appear. If you see an
   error, check the reference and confirm that both the kit and base image are public.
5. Configure the sandbox and select **Run**.
@z

@x
The credentials available in the launcher depend on the kit. A custom kit must
declare the credentials it needs, including GitHub credentials for private
repository access. See [Secrets](secrets.md).
@y
The credentials available in the launcher depend on the kit. A custom kit must
declare the credentials it needs, including GitHub credentials for private
repository access. See [Secrets](secrets.md).
@z

@x
## Kit size limits
@y
## Kit size limits
@z

@x
Custom kits can contain up to 64 MiB of registry content, measured as the total
size of the config blob and compressed layers declared in the kit manifest.
The kit's file payload must also fit within 256 MiB when loaded for launch.
These limits apply to the kit artifact, not its referenced base image.
@y
Custom kits can contain up to 64 MiB of registry content, measured as the total
size of the config blob and compressed layers declared in the kit manifest.
The kit's file payload must also fit within 256 MiB when loaded for launch.
These limits apply to the kit artifact, not its referenced base image.
@z

@x
If the launcher reports "That kit is larger than this platform accepts", the
reference exceeds the 64 MiB limit. Check that the reference points to a
sandbox kit rather than a container image. Put large dependencies in the
base image and keep the kit's bundled files small.
@y
If the launcher reports "That kit is larger than this platform accepts", the
reference exceeds the 64 MiB limit. Check that the reference points to a
sandbox kit rather than a container image. Put large dependencies in the
base image and keep the kit's bundled files small.
@z

@x
## Create your own kit
@y
## Create your own kit
@z

@x
To ask your coding agent to help create a kit, copy the prompt from **Kits** and
paste it into your agent. Follow the **Kit authoring docs** link for instructions,
or see [Kit authoring](/manuals/sandboxes/kits/author/_index.md).
@y
To ask your coding agent to help create a kit, copy the prompt from **Kits** and
paste it into your agent. Follow the **Kit authoring docs** link for instructions,
or see [Kit authoring](/manuals/sandboxes/kits/author/_index.md).
@z

@x
See [Build and distribute kits](/manuals/sandboxes/kits/author/distribute.md#publish-an-image)
to publish a workload your teammates can launch by reference.
@y
See [Build and distribute kits](/manuals/sandboxes/kits/author/distribute.md#publish-an-image)
to publish a workload your teammates can launch by reference.
@z
