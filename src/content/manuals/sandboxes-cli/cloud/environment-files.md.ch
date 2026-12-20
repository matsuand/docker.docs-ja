%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Work on a project in a cloud sandbox with an environment file
linkTitle: Run a project from a file
description: Create a repeatable cloud sandbox with sbx env, copy in your project, work with an agent, and retrieve your changes.
keywords: docker sandboxes, cloud sandbox, sbx env, sbxenv, environment file
@y
title: Work on a project in a cloud sandbox with an environment file
linkTitle: Run a project from a file
description: Create a repeatable cloud sandbox with sbx env, copy in your project, work with an agent, and retrieve your changes.
keywords: docker sandboxes, cloud sandbox, sbx env, sbxenv, environment file
@z

@x
You can use a project's environment file to run the same agent in a cloud
sandbox. The sandbox has its own filesystem, so you can work on a copy of
your project and bring the agent's changes back for review.
@y
You can use a project's environment file to run the same agent in a cloud
sandbox. The sandbox has its own filesystem, so you can work on a copy of
your project and bring the agent's changes back for review.
@z

@x
## Prepare your environment
@y
## Prepare your environment
@z

@x
Sign in to the CLI with the Docker account that has your
[cloud sandbox subscription](_index.md#prerequisites). Cloud compute charges apply. Use the [environment file example](../configuration/environment-files.md#start-an-environment)
or adapt your own project file. The commands below run from the directory
containing `sbxenv.yaml` and the project directory `web-app/`. The example uses `name: web-app`
and `agent: claude`. Leave local workspace and port
settings in `local.yaml` and omit that file from the cloud commands.
@y
Sign in to the CLI with the Docker account that has your
[cloud sandbox subscription](_index.md#prerequisites). Cloud compute charges apply. Use the [environment file example](../configuration/environment-files.md#start-an-environment)
or adapt your own project file. The commands below run from the directory
containing `sbxenv.yaml` and the project directory `web-app/`. The example uses `name: web-app`
and `agent: claude`. Leave local workspace and port
settings in `local.yaml` and omit that file from the cloud commands.
@z

@x
Configure [model access for the agent](../start.md#choose-a-model-source).
For example, to use your own Anthropic API key, save it in the cloud secret
store before creation:
@y
Configure [model access for the agent](../start.md#choose-a-model-source).
For example, to use your own Anthropic API key, save it in the cloud secret
store before creation:
@z

@x
```console
$ sbx --cloud secret set anthropic
```
@y
```console
$ sbx --cloud secret set anthropic
```
@z

@x
If you plan to push commits to GitHub from the sandbox, also set a token with
write access to the repository. Scope the token to the name in your file:
@y
If you plan to push commits to GitHub from the sandbox, also set a token with
write access to the repository. Scope the token to the name in your file:
@z

@x
```console
$ sbx --cloud secret set github --sandbox web-app
```
@y
```console
$ sbx --cloud secret set github --sandbox web-app
```
@z

@x
The environment selects its cloud credentials at creation. If you decide to
push later, you can still copy the work back and push from your local checkout.
@y
The environment selects its cloud credentials at creation. If you decide to
push later, you can still copy the work back and push from your local checkout.
@z

@x
## Create the sandbox and add your project
@y
## Create the sandbox and add your project
@z

@x
Review the plan, including any inherited credentials, then create the sandbox
without attaching. This example sets a two-hour lifetime ending in deletion.
[Choose a different timeout](lifetimes.md#set-a-deadline) if you need longer.
@y
Review the plan, including any inherited credentials, then create the sandbox
without attaching. This example sets a two-hour lifetime ending in deletion.
[Choose a different timeout](lifetimes.md#set-a-deadline) if you need longer.
@z

@x
```console
$ sbx --cloud env plan sbxenv.yaml
$ sbx --cloud env create --ttl 2h --on-timeout delete sbxenv.yaml
```
@y
```console
$ sbx --cloud env plan sbxenv.yaml
$ sbx --cloud env create --ttl 2h --on-timeout delete sbxenv.yaml
```
@z

@x
Review the contents of `web-app/` before copying. The upload includes
uncommitted changes and ignored files such as `.env`. If the directory
contains secrets, dependencies, or build output you want to exclude, copy
only the files you need into a staging directory and upload that directory.
@y
Review the contents of `web-app/` before copying. The upload includes
uncommitted changes and ignored files such as `.env`. If the directory
contains secrets, dependencies, or build output you want to exclude, copy
only the files you need into a staging directory and upload that directory.
@z

@x
```console
$ sbx --cloud cp ./web-app web-app:/home/agent/workspace/web-app
```
@y
```console
$ sbx --cloud cp ./web-app web-app:/home/agent/workspace/web-app
```
@z

@x
Use a destination that doesn't already exist so the project lands at the
path shown. The copy is a one-time transfer. Directory uploads skip symbolic
links by default and omit empty directories. See [Transfer files](usage.md#transfer-files)
for copy options.
@y
Use a destination that doesn't already exist so the project lands at the
path shown. The copy is a one-time transfer. Directory uploads skip symbolic
links by default and omit empty directories. See [Transfer files](usage.md#transfer-files)
for copy options.
@z

@x
For a Git workflow, you can also clone a repository inside the sandbox.
Cloning a specific commit gives contributors the same starting point. Check
the [network policy](network-policy.md) for hosts the agent needs to reach.
@y
For a Git workflow, you can also clone a repository inside the sandbox.
Cloning a specific commit gives contributors the same starting point. Check
the [network policy](network-policy.md) for hosts the agent needs to reach.
@z

@x
## Work with the agent
@y
## Work with the agent
@z

@x
Attach to the environment:
@y
Attach to the environment:
@z

@x
```console
$ sbx --cloud env run sbxenv.yaml
```
@y
```console
$ sbx --cloud env run sbxenv.yaml
```
@z

@x
For example, ask the agent to work in `/home/agent/workspace/web-app`,
install the project's dependencies, and run its tests. Press `Ctrl+\` to
detach and run the same command to reconnect. Omit the timeout flags when
reconnecting. If you [override the launch command](../configuration/environment-files.md#set-the-launch-command),
`run` starts a fresh session.
@y
For example, ask the agent to work in `/home/agent/workspace/web-app`,
install the project's dependencies, and run its tests. Press `Ctrl+\` to
detach and run the same command to reconnect. Omit the timeout flags when
reconnecting. If you [override the launch command](../configuration/environment-files.md#set-the-launch-command),
`run` starts a fresh session.
@z

@x
You can also inspect a copied Git working tree from your terminal:
@y
You can also inspect a copied Git working tree from your terminal:
@z

@x
```console
$ sbx --cloud env exec sbxenv.yaml -- \
    git -C /home/agent/workspace/web-app diff --stat
```
@y
```console
$ sbx --cloud env exec sbxenv.yaml -- \
    git -C /home/agent/workspace/web-app diff --stat
```
@z

@x
## Retrieve your work and clean up
@y
## Retrieve your work and clean up
@z

@x
Copy the project back before the sandbox expires. Choose a fresh local
directory so you can review the result alongside your original checkout:
@y
Copy the project back before the sandbox expires. Choose a fresh local
directory so you can review the result alongside your original checkout:
@z

@x
```console
$ sbx --cloud cp web-app:/home/agent/workspace/web-app ./web-app-result
```
@y
```console
$ sbx --cloud cp web-app:/home/agent/workspace/web-app ./web-app-result
```
@z

@x
### Push changes to GitHub instead
@y
### Push changes to GitHub instead
@z

@x
If you configured a GitHub token, the agent can push from a cloned repository
or a copied working tree that includes its `.git` history. Use an HTTPS
remote the token can write to. For example, ask the agent to commit its
changes on a branch named `cloud-fixes` and push the branch to `origin`.
In your local checkout, retrieve the branch for review:
@y
If you configured a GitHub token, the agent can push from a cloned repository
or a copied working tree that includes its `.git` history. Use an HTTPS
remote the token can write to. For example, ask the agent to commit its
changes on a branch named `cloud-fixes` and push the branch to `origin`.
In your local checkout, retrieve the branch for review:
@z

@x
```console
$ git -C web-app fetch origin
$ git -C web-app switch --track origin/cloud-fixes
```
@y
```console
$ git -C web-app fetch origin
$ git -C web-app switch --track origin/cloud-fixes
```
@z

@x
### Remove the environment
@y
### Remove the environment
@z

@x
Once you've retrieved the files or commits, run the removal command and
review the destroy plan before approving it:
@y
Once you've retrieved the files or commits, run the removal command and
review the destroy plan before approving it:
@z

@x
```console
$ sbx --cloud env rm sbxenv.yaml
```
@y
```console
$ sbx --cloud env rm sbxenv.yaml
```
@z

@x
## Automate the initial upload
@y
## Automate the initial upload
@z

@x
For repeated cloud runs, put the copy command in a second file named
`upload.yaml`, alongside `sbxenv.yaml`. The `postCreate` command runs on
your machine after creation and before the agent attaches:
@y
For repeated cloud runs, put the copy command in a second file named
`upload.yaml`, alongside `sbxenv.yaml`. The `postCreate` command runs on
your machine after creation and before the agent attaches:
@z

@x
```yaml
lifecycle:
  postCreate:
    - name: Upload project
      command: sbx --cloud cp ./web-app "$SBX_SANDBOX_NAME:/home/agent/workspace/web-app"
```
@y
```yaml
lifecycle:
  postCreate:
    - name: Upload project
      command: sbx --cloud cp ./web-app "$SBX_SANDBOX_NAME:/home/agent/workspace/web-app"
```
@z

@x
For a fresh environment, pass both files from the start:
@y
For a fresh environment, pass both files from the start:
@z

@x
```console
$ sbx --cloud env run --ttl 2h --on-timeout delete sbxenv.yaml upload.yaml
```
@y
```console
$ sbx --cloud env run --ttl 2h --on-timeout delete sbxenv.yaml upload.yaml
```
@z

@x
The upload reads `web-app/` relative to the first file's directory. The same
file selection rules apply as for the manual copy. Reconnecting skips the
upload, so it leaves the agent's work in place:
@y
The upload reads `web-app/` relative to the first file's directory. The same
file selection rules apply as for the manual copy. Reconnecting skips the
upload, so it leaves the agent's work in place:
@z

@x
```console
$ sbx --cloud env run sbxenv.yaml upload.yaml
```
@y
```console
$ sbx --cloud env run sbxenv.yaml upload.yaml
```
@z

@x
If the upload fails, the sandbox still exists. Finish the copy manually or
retrieve any work you need and remove the environment with
`sbx --cloud env rm sbxenv.yaml upload.yaml`. See
[Lifecycle commands](../configuration/environment-files.md#lifecycle) for
working directories, hook timing, and the variables available to host commands.
@y
If the upload fails, the sandbox still exists. Finish the copy manually or
retrieve any work you need and remove the environment with
`sbx --cloud env rm sbxenv.yaml upload.yaml`. See
[Lifecycle commands](../configuration/environment-files.md#lifecycle) for
working directories, hook timing, and the variables available to host commands.
@z
