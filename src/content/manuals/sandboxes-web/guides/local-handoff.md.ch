%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Continue local work in the cloud
linkTitle: Local-to-cloud handoff
description: Prepare a bounded agent task in a local sandbox, move its filesystem to the cloud, and retrieve the results.
keywords: docker sandboxes, cloud sandboxes, workflows, local-to-cloud handoff
@y
title: Continue local work in the cloud
linkTitle: Local-to-cloud handoff
description: Prepare a bounded agent task in a local sandbox, move its filesystem to the cloud, and retrieve the results.
keywords: docker sandboxes, cloud sandboxes, workflows, local-to-cloud handoff
@z

@x
Prepare a sample review locally, then let an agent finish it in the cloud while
your computer is disconnected. Retrieve the report before removing either
sandbox.
@y
Prepare a sample review locally, then let an agent finish it in the cloud while
your computer is disconnected. Retrieve the report before removing either
sandbox.
@z

@x
For what moves with the sandbox and what stays on your computer, see
[Move a sandbox between local and cloud](/manuals/sandboxes/local-handoff.md).
@y
For what moves with the sandbox and what stays on your computer, see
[Move a sandbox between local and cloud](/manuals/sandboxes/local-handoff.md).
@z

@x
## Before you begin
@y
## Before you begin
@z

@x
Install [`sbx` and a supported local runtime](/manuals/sandboxes-cli/install.md).
Use CLI version 0.45.0 or later and an individual Docker account with an active
[cloud sandbox subscription](/manuals/sandboxes-web/signup.md#activate-cloud-access).
This review uses an Anthropic API key for Claude Code in both environments.
@y
Install [`sbx` and a supported local runtime](/manuals/sandboxes-cli/install.md).
Use CLI version 0.45.0 or later and an individual Docker account with an active
[cloud sandbox subscription](/manuals/sandboxes-web/signup.md#activate-cloud-access).
This review uses an Anthropic API key for Claude Code in both environments.
@z

@x
This walkthrough creates a pay-as-you-go cloud sandbox. Compute charges
continue while the destination runs, even when disconnected.
Anthropic bills inference separately. The public sample needs no GitHub token.
Use the managed credential stores so keys stay out of the filesystem snapshot:
@y
This walkthrough creates a pay-as-you-go cloud sandbox. Compute charges
continue while the destination runs, even when disconnected.
Anthropic bills inference separately. The public sample needs no GitHub token.
Use the managed credential stores so keys stay out of the filesystem snapshot:
@z

@x
```console
$ sbx login
$ sbx --cloud diagnose
$ sbx secret set anthropic
$ sbx --cloud secret set anthropic
```
@y
```console
$ sbx login
$ sbx --cloud diagnose
$ sbx secret set anthropic
$ sbx --cloud secret set anthropic
```
@z

@x
Local and cloud secret stores are separate. See
[Store a secret](/manuals/sandboxes-cli/configuration/credentials/_index.md#store-a-secret).
@y
Local and cloud secret stores are separate. See
[Store a secret](/manuals/sandboxes-cli/configuration/credentials/_index.md#store-a-secret).
@z

@x
## Prepare files inside the local sandbox
@y
## Prepare files inside the local sandbox
@z

@x
Create a local sandbox without a workspace argument, then clone the project
inside the sandbox. That puts the repository on the filesystem you'll move.
The move excludes directories mounted from your computer and clone-mode
volumes.
@y
Create a local sandbox without a workspace argument, then clone the project
inside the sandbox. That puts the repository on the filesystem you'll move.
The move excludes directories mounted from your computer and clone-mode
volumes.
@z

@x
```console
$ sbx create --name handoff-local --cpus 2 --memory 4g claude
$ sbx policy allow network github.com:443 --sandbox handoff-local
$ sbx exec handoff-local git clone https://github.com/docker/welcome-to-docker.git /home/agent/workspace/project
$ sbx run --name handoff-local
```
@y
```console
$ sbx create --name handoff-local --cpus 2 --memory 4g claude
$ sbx policy allow network github.com:443 --sandbox handoff-local
$ sbx exec handoff-local git clone https://github.com/docker/welcome-to-docker.git /home/agent/workspace/project
$ sbx run --name handoff-local
```
@z

@x
The move copies the sandbox filesystem. You'll start a new agent process in
the cloud, so ask the local agent to write the remaining task to a file the
cloud agent can read:
@y
The move copies the sandbox filesystem. You'll start a new agent process in
the cloud, so ask the local agent to write the remaining task to a file the
cloud agent can read:
@z

@x
```text
Read /home/agent/workspace/project. Don't modify it or install dependencies.
Record the full git HEAD revision and confirm the working tree is clean.
Write /home/agent/workspace/HANDOFF.md with that baseline, the project path,
and this remaining task:
Review package.json and the Dockerfile. Explain the build and startup commands,
identify the application's listening port, and recommend one small improvement
with a source path and reason. Don't modify the application or install anything.
Save the review to /home/agent/workspace/review.md. Include the baseline revision,
files read, and limitations. Don't claim to have run the application.
Don't start this review yet.
```
@y
```text
Read /home/agent/workspace/project. Don't modify it or install dependencies.
Record the full git HEAD revision and confirm the working tree is clean.
Write /home/agent/workspace/HANDOFF.md with that baseline, the project path,
and this remaining task:
Review package.json and the Dockerfile. Explain the build and startup commands,
identify the application's listening port, and recommend one small improvement
with a source path and reason. Don't modify the application or install anything.
Save the review to /home/agent/workspace/review.md. Include the baseline revision,
files read, and limitations. Don't claim to have run the application.
Don't start this review yet.
```
@z

@x
Exit the local agent when preparation is complete. Before you move the sandbox, remove any credential files saved during
interactive sign-in. These files are part of the snapshot. Managed secrets
stay in their secret store.
@y
Exit the local agent when preparation is complete. Before you move the sandbox, remove any credential files saved during
interactive sign-in. These files are part of the snapshot. Managed secrets
stay in their secret store.
@z

@x
## Move the filesystem
@y
## Move the filesystem
@z

@x
The cloud sandbox uses the same platform as the local sandbox. Check that
your cloud account supports that platform, then run the move from your
computer:
@y
The cloud sandbox uses the same platform as the local sandbox. Check that
your cloud account supports that platform, then run the move from your
computer:
@z

@x
```console
$ sbx move handoff-local --to cloud --ttl 2h --on-timeout stop
```
@y
```console
$ sbx move handoff-local --to cloud --ttl 2h --on-timeout stop
```
@z

@x
The move stops the local sandbox, captures the filesystem in a template, and
creates a cloud sandbox from that template. Use the cloud sandbox ID printed
by the command (starting with `sbx_`) in place of `<CLOUD_ID>`. The template
contains `HANDOFF.md` and remains available after you remove the cloud sandbox.
@y
The move stops the local sandbox, captures the filesystem in a template, and
creates a cloud sandbox from that template. Use the cloud sandbox ID printed
by the command (starting with `sbx_`) in place of `<CLOUD_ID>`. The template
contains `HANDOFF.md` and remains available after you remove the cloud sandbox.
@z

@x
The `--on-timeout stop` option pauses the cloud sandbox after two hours.
You can resume the sandbox to finish the review. If the destination cannot
stop and resume, the move fails.
@y
The `--on-timeout stop` option pauses the cloud sandbox after two hours.
You can resume the sandbox to finish the review. If the destination cannot
stop and resume, the move fails.
@z

@x
## Continue in the web console
@y
## Continue in the web console
@z

@x
Open the [web console](https://sandboxes.docker.com/) and sign in with the
same Docker account you used for the CLI. Open **Sandboxes** and select the
destination using the ID printed by the move. Use its browser terminal to
continue the task.
@y
Open the [web console](https://sandboxes.docker.com/) and sign in with the
same Docker account you used for the CLI. Open **Sandboxes** and select the
destination using the ID printed by the move. Use its browser terminal to
continue the task.
@z

@x
Before starting work, confirm the destination's architecture, compute size,
and expiration match your expectations. Check that your cloud Anthropic
credential is set. This task needs no published ports; remove any unintended
exposure. Verify the
[cloud network policy](/manuals/sandboxes-cli/cloud/network-policy.md) permits
the model provider; local network rules don't transfer.
@y
Before starting work, confirm the destination's architecture, compute size,
and expiration match your expectations. Check that your cloud Anthropic
credential is set. This task needs no published ports; remove any unintended
exposure. Verify the
[cloud network policy](/manuals/sandboxes-cli/cloud/network-policy.md) permits
the model provider; local network rules don't transfer.
@z

@x
Open another shell in the cloud sandbox and read the file the local agent wrote:
@y
Open another shell in the cloud sandbox and read the file the local agent wrote:
@z

@x
```console
$ cat /home/agent/workspace/HANDOFF.md
```
@y
```console
$ cat /home/agent/workspace/HANDOFF.md
```
@z

@x
Expect the recorded baseline, project path, and remaining task. Return to the
agent's terminal and enter the following prompt to continue the review:
@y
Expect the recorded baseline, project path, and remaining task. Return to the
agent's terminal and enter the following prompt to continue the review:
@z

@x
```text
Read /home/agent/workspace/HANDOFF.md. Confirm the baseline revision and clean
working tree before doing the remaining review. Stop and report a mismatch.
Complete only the recorded task and save /home/agent/workspace/review.md.
```
@y
```text
Read /home/agent/workspace/HANDOFF.md. Confirm the baseline revision and clean
working tree before doing the remaining review. Stop and report a mismatch.
Complete only the recorded task and save /home/agent/workspace/review.md.
```
@z

@x
## Disconnect and retrieve the result
@y
## Disconnect and retrieve the result
@z

@x
Once the agent starts, close the browser tab to disconnect. The cloud agent
can continue while your computer is disconnected. If the two-hour timer expires, the agent pauses until you resume the sandbox.
@y
Once the agent starts, close the browser tab to disconnect. The cloud agent
can continue while your computer is disconnected. If the two-hour timer expires, the agent pauses until you resume the sandbox.
@z

@x
Return to **Sandboxes** in the console and reopen the destination. If it is
paused, select **Restore to connect**. Resuming starts a fresh timer. Review
the agent's response in the browser terminal.
@y
Return to **Sandboxes** in the console and reopen the destination. If it is
paused, select **Restore to connect**. Resuming starts a fresh timer. Review
the agent's response in the browser terminal.
@z

@x
> [!TIP]
> If the terminal appears stuck after reconnecting, resize your browser window
> to prompt the agent interface to redraw.
@y
> [!TIP]
> If the terminal appears stuck after reconnecting, resize your browser window
> to prompt the agent interface to redraw.
@z

@x
When the report is ready, return to your computer's terminal and copy both files:
@y
When the report is ready, return to your computer's terminal and copy both files:
@z

@x
```console
$ sbx --cloud ttl <CLOUD_ID>
$ sbx --cloud cp <CLOUD_ID>:/home/agent/workspace/review.md ./review.md
$ sbx --cloud cp <CLOUD_ID>:/home/agent/workspace/HANDOFF.md ./HANDOFF.md
```
@y
```console
$ sbx --cloud ttl <CLOUD_ID>
$ sbx --cloud cp <CLOUD_ID>:/home/agent/workspace/review.md ./review.md
$ sbx --cloud cp <CLOUD_ID>:/home/agent/workspace/HANDOFF.md ./HANDOFF.md
```
@z

@x
Open the local copy of `review.md`. Check the reported revision against
`HANDOFF.md` and the build and startup commands against the source files.
The report should make clear that the agent reviewed the code without
running the application.
@y
Open the local copy of `review.md`. Check the reported revision against
`HANDOFF.md` and the build and startup commands against the source files.
The report should make clear that the agent reviewed the code without
running the application.
@z

@x
## Clean up both sandboxes
@y
## Clean up both sandboxes
@z

@x
After verifying your saved files, remove the destination, its template, and the
local source. First inspect the destination to identify its backing template,
then list the templates. Find the matching entry, typically named
`moved-handoff-local-<SUFFIX>`, and use its ID as `<TEMPLATE_ID>`. Check the ID
against the inspected sandbox so you remove only this move's snapshot:
@y
After verifying your saved files, remove the destination, its template, and the
local source. First inspect the destination to identify its backing template,
then list the templates. Find the matching entry, typically named
`moved-handoff-local-<SUFFIX>`, and use its ID as `<TEMPLATE_ID>`. Check the ID
against the inspected sandbox so you remove only this move's snapshot:
@z

@x
```console
$ sbx --cloud inspect <CLOUD_ID>
$ sbx --cloud template ls
```
@y
```console
$ sbx --cloud inspect <CLOUD_ID>
$ sbx --cloud template ls
```
@z

@x
Delete the cloud sandbox before removing its backing template:
@y
Delete the cloud sandbox before removing its backing template:
@z

@x
```console
$ sbx --cloud rm <CLOUD_ID>
$ sbx --cloud template rm <TEMPLATE_ID>
$ sbx rm handoff-local
$ sbx --cloud ls
$ sbx --cloud template ls
$ sbx ls
```
@y
```console
$ sbx --cloud rm <CLOUD_ID>
$ sbx --cloud template rm <TEMPLATE_ID>
$ sbx rm handoff-local
$ sbx --cloud ls
$ sbx --cloud template ls
$ sbx ls
```
@z

@x
Confirm both sandboxes and the template are absent. The template contains the
captured filesystem, so removing only the sandbox leaves that snapshot stored.
Removal deletes files stored only in those resources.
If retaining the cloud destination instead, stop it and confirm its state with
`sbx --cloud ls` to stop compute charges. Check the expiration again after any
resume. See [Stop or remove a sandbox](/manuals/sandboxes-cli/cloud/usage.md#stop-or-remove-a-sandbox).
@y
Confirm both sandboxes and the template are absent. The template contains the
captured filesystem, so removing only the sandbox leaves that snapshot stored.
Removal deletes files stored only in those resources.
If retaining the cloud destination instead, stop it and confirm its state with
`sbx --cloud ls` to stop compute charges. Check the expiration again after any
resume. See [Stop or remove a sandbox](/manuals/sandboxes-cli/cloud/usage.md#stop-or-remove-a-sandbox).
@z
