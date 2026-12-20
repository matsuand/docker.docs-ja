%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

% __SUBDIR__ 対応

@x
title: Sandbox environment files
linkTitle: Environment files
@y
title: Sandbox environment files
linkTitle: Environment files
@z

@x
description: Use a declarative sbxenv.yaml file to describe and share your sandbox configuration.
keywords:
  - docker sandboxes
  - sbx env
  - sbxenv
  - environment file
  - sandbox configuration
  - declarative
@y
description: Use a declarative sbxenv.yaml file to describe and share your sandbox configuration.
keywords:
  - docker sandboxes
  - sbx env
  - sbxenv
  - environment file
  - sandbox configuration
  - declarative
@z

@x
      text: Experimental
@y
      text: 試験的
@z

@x
An environment file records how to set up a project's sandbox. Contributors
can use the same agent, kits, and environment variables locally or in the
cloud. The CLI reads the file on the machine where you run `sbx env`.
@y
An environment file records how to set up a project's sandbox. Contributors
can use the same agent, kits, and environment variables locally or in the
cloud. The CLI reads the file on the machine where you run `sbx env`.
@z

@x
Use a [kit](/manuals/sandboxes/kits/_index.md) to package a tool
and its requirements. Use an environment file to select kits for a project
and configure the sandbox where they'll run.
@y
Use a [kit](/manuals/sandboxes/kits/_index.md) to package a tool
and its requirements. Use an environment file to select kits for a project
and configure the sandbox where they'll run.
@z

@x
> [!NOTE]
> `sbx env` is experimental. The command interface and file format may change.
@y
> [!NOTE]
> `sbx env` is experimental. The command interface and file format may change.
@z

@x
## Start an environment
@y
## Start an environment
@z

@x
For a project named `web-app`, keep the environment file beside the project
directory. This puts the configuration outside the workspace the agent can edit:
@y
For a project named `web-app`, keep the environment file beside the project
directory. This puts the configuration outside the workspace the agent can edit:
@z

@x
```text
web-app-env/
├── sbxenv.yaml
├── local.yaml
└── web-app/
```
@y
```text
web-app-env/
├── sbxenv.yaml
├── local.yaml
└── web-app/
```
@z

@x
In `sbxenv.yaml`, select the agent and set the variables it needs wherever
the sandbox runs:
@y
In `sbxenv.yaml`, select the agent and set the variables it needs wherever
the sandbox runs:
@z

@x
```yaml
schemaVersion: "1"
name: web-app
agent: claude
env:
  NODE_ENV: test
```
@y
```yaml
schemaVersion: "1"
name: web-app
agent: claude
env:
  NODE_ENV: test
```
@z

@x
For local development, add the workspace and development port in `local.yaml`:
@y
For local development, add the workspace and development port in `local.yaml`:
@z

@x
```yaml
workspace: ./web-app
ports:
  - sandbox: 3000
    host: 3000
```
@y
```yaml
workspace: ./web-app
ports:
  - sandbox: 3000
    host: 3000
```
@z

@x
[Choose a model source](../start.md#choose-a-model-source) for the agent.
To use your Docker inference credits, add the inference kit under [`kits`](#kits) in `sbxenv.yaml`. From `web-app-env`, pass both files to the CLI:
@y
[Choose a model source](../start.md#choose-a-model-source) for the agent.
To use your Docker inference credits, add the inference kit under [`kits`](#kits) in `sbxenv.yaml`. From `web-app-env`, pass both files to the CLI:
@z

@x
```console
$ sbx env run sbxenv.yaml local.yaml
```
@y
```console
$ sbx env run sbxenv.yaml local.yaml
```
@z

@x
Review and approve the plan. The CLI creates the sandbox, mounts `web-app`,
publishes port 3000, and attaches to Claude Code. Run the same command to
return to the sandbox. If you only run locally, you can keep all the settings
in `sbxenv.yaml` and run `sbx env run` from its directory.
@y
Review and approve the plan. The CLI creates the sandbox, mounts `web-app`,
publishes port 3000, and attaches to Claude Code. Run the same command to
return to the sandbox. If you only run locally, you can keep all the settings
in `sbxenv.yaml` and run `sbx env run` from its directory.
@z

@x
### Use a cloud environment
@y
### Use a cloud environment
@z

@x
You can use the same project file for a separate cloud sandbox. Sign in with the account
that has your [cloud sandbox subscription](../cloud/_index.md#prerequisites).
To preview the cloud configuration, pass only the shared file:
@y
You can use the same project file for a separate cloud sandbox. Sign in with the account
that has your [cloud sandbox subscription](../cloud/_index.md#prerequisites).
To preview the cloud configuration, pass only the shared file:
@z

@x
```console
$ sbx --cloud env plan sbxenv.yaml
```
@y
```console
$ sbx --cloud env plan sbxenv.yaml
```
@z

@x
A cloud sandbox has its own filesystem. Copy your project into the sandbox
or clone a repository there. Follow [Work on a project in a cloud sandbox](../cloud/environment-files.md)
to run the agent and bring the changes back.
@y
A cloud sandbox has its own filesystem. Copy your project into the sandbox
or clone a repository there. Follow [Work on a project in a cloud sandbox](../cloud/environment-files.md)
to run the agent and bring the changes back.
@z

@x
To adapt an existing file, move host mounts, port mappings, and other local
settings into a file you pass only on local runs. The [file reference](#file-reference)
identifies those settings. The cloud CLI rejects unsupported declarations
before it runs host commands or creates the sandbox. Passing a file path skips any
[user defaults](#set-user-defaults) in `~/.sbxenv.yaml`.
@y
To adapt an existing file, move host mounts, port mappings, and other local
settings into a file you pass only on local runs. The [file reference](#file-reference)
identifies those settings. The cloud CLI rejects unsupported declarations
before it runs host commands or creates the sandbox. Passing a file path skips any
[user defaults](#set-user-defaults) in `~/.sbxenv.yaml`.
@z

@x
### Protect the environment file
@y
### Protect the environment file
@z

@x
Environment files can declare lifecycle, secret, and MCP commands that run on
your host. Keep them outside writable sandbox mounts so the agent cannot change
what a later invocation runs. This applies to both the primary workspace and
`additionalWorkspaces`.
@y
Environment files can declare lifecycle, secret, and MCP commands that run on
your host. Keep them outside writable sandbox mounts so the agent cannot change
what a later invocation runs. This applies to both the primary workspace and
`additionalWorkspaces`.
@z

@x
If you need to keep an environment file in a direct-mounted workspace, place
it directly in the workspace root. `sbx` mounts the file read-only by default,
but a file in a subdirectory can still be replaced by renaming its parent
directory.
@y
If you need to keep an environment file in a direct-mounted workspace, place
it directly in the workspace root. `sbx` mounts the file read-only by default,
but a file in a subdirectory can still be replaced by renaming its parent
directory.
@z

@x
For a local environment where you intend the agent to edit the file, set
`sandboxOptions.writableEnvFiles: true`. The plan reports that the file is
writable. Use this option only when you trust the agent to change commands
that future invocations run on your host.
@y
For a local environment where you intend the agent to edit the file, set
`sandboxOptions.writableEnvFiles: true`. The plan reports that the file is
writable. Use this option only when you trust the agent to change commands
that future invocations run on your host.
@z

@x
## Commands
@y
## Commands
@z

@x
| Command                                                                       | Description                                                                          |
| ----------------------------------------------------------------------------- | ------------------------------------------------------------------------------------ |
| `sbx env plan [PATH...]`                                                       | Shows what applying the environment would change without changing or approving it    |
| [`sbx env run`](/reference/cli/sbx/env/run/) `[PATH...] [-- ARG...]`          | Applies the approved plan, creates the environment if needed, and attaches            |
| [`sbx env create`](/reference/cli/sbx/env/create/) `[PATH...]`                | Applies the approved plan and creates the environment without attaching              |
| [`sbx env exec`](/reference/cli/sbx/env/exec/) `[PATH...] -- COMMAND [ARG...]` | Runs a command in the environment, offering to create a missing sandbox interactively |
| [`sbx env rm`](/reference/cli/sbx/env/rm/) `[PATH...]`                        | Shows a destroy plan, then removes the sandbox and resources named in the plan        |
@y
| Command                                                                       | Description                                                                          |
| ----------------------------------------------------------------------------- | ------------------------------------------------------------------------------------ |
| `sbx env plan [PATH...]`                                                       | Shows what applying the environment would change without changing or approving it    |
| [`sbx env run`](__SUBDIR__/reference/cli/sbx/env/run/) `[PATH...] [-- ARG...]`          | Applies the approved plan, creates the environment if needed, and attaches            |
| [`sbx env create`](__SUBDIR__/reference/cli/sbx/env/create/) `[PATH...]`                | Applies the approved plan and creates the environment without attaching              |
| [`sbx env exec`](__SUBDIR__/reference/cli/sbx/env/exec/) `[PATH...] -- COMMAND [ARG...]` | Runs a command in the environment, offering to create a missing sandbox interactively |
| [`sbx env rm`](__SUBDIR__/reference/cli/sbx/env/rm/) `[PATH...]`                        | Shows a destroy plan, then removes the sandbox and resources named in the plan        |
@z

@x
Use the same commands with `sbx --cloud env` for a cloud environment.
@y
Use the same commands with `sbx --cloud env` for a cloud environment.
@z

@x
To use an environment file, pass its path to `sbx env`. If you pass a
directory, `sbx` looks for `sbxenv.yaml` inside it. If you don't pass a path,
`sbx` looks in the directory you run the command from and loads your
[user defaults](#set-user-defaults), if present.
@y
To use an environment file, pass its path to `sbx env`. If you pass a
directory, `sbx` looks for `sbxenv.yaml` inside it. If you don't pass a path,
`sbx` looks in the directory you run the command from and loads your
[user defaults](#set-user-defaults), if present.
@z

@x
Every `sbx env` subcommand accepts `--name`. This flag sets the sandbox name
for that command, overriding the `name` field in the file or the automatically
generated name:
@y
Every `sbx env` subcommand accepts `--name`. This flag sets the sandbox name
for that command, overriding the `name` field in the file or the automatically
generated name:
@z

@x
```console
$ sbx env create --name web-app-test
$ sbx env exec --name web-app-test -- npm test
$ sbx env rm --name web-app-test
```
@y
```console
$ sbx env create --name web-app-test
$ sbx env exec --name web-app-test -- npm test
$ sbx env rm --name web-app-test
```
@z

@x
Use the same file paths in the same order for each command. If you set
`--name`, keep that name too. The CLI records a cloud sandbox's identity
on your machine. To manage it again, use the same machine, Docker account,
and cloud endpoint.
@y
Use the same file paths in the same order for each command. If you set
`--name`, keep that name too. The CLI records a cloud sandbox's identity
on your machine. To manage it again, use the same machine, Docker account,
and cloud endpoint.
@z

@x
### Create an environment sandbox
@y
### Create an environment sandbox
@z

@x
Create the sandbox without attaching:
@y
Create the sandbox without attaching:
@z

@x
```console
$ sbx env create
```
@y
```console
$ sbx env create
```
@z

@x
To create the sandbox and attach to the agent, use `sbx env run` instead:
@y
To create the sandbox and attach to the agent, use `sbx env run` instead:
@z

@x
```console
$ sbx env run
```
@y
```console
$ sbx env run
```
@z

@x
Both commands follow the [plan approval process](#review-an-environment-plan)
and run `initialize` [lifecycle commands](#lifecycle). After creating a sandbox,
they run `postCreate` commands before returning or attaching.
@y
Both commands follow the [plan approval process](#review-an-environment-plan)
and run `initialize` [lifecycle commands](#lifecycle). After creating a sandbox,
they run `postCreate` commands before returning or attaching.
@z

@x
To run a command in the sandbox, use `sbx env exec`. If the sandbox is missing,
`exec` offers to create it when stdin is interactive. Creation follows the same
approval and lifecycle process before running your command. For an existing
sandbox, `exec` skips lifecycle commands. With noninteractive stdin or
`--no-input`, create the sandbox first with `sbx env create`. See
[Reuse an environment in automation](#reuse-an-environment-in-automation).
@y
To run a command in the sandbox, use `sbx env exec`. If the sandbox is missing,
`exec` offers to create it when stdin is interactive. Creation follows the same
approval and lifecycle process before running your command. For an existing
sandbox, `exec` skips lifecycle commands. With noninteractive stdin or
`--no-input`, create the sandbox first with `sbx env create`. See
[Reuse an environment in automation](#reuse-an-environment-in-automation).
@z

@x
### Set user defaults
@y
### Set user defaults
@z

@x
Create `~/.sbxenv.yaml` to share settings across your projects. For example,
this file selects Claude as the agent and mounts the directory you run
`sbx env` from:
@y
Create `~/.sbxenv.yaml` to share settings across your projects. For example,
this file selects Claude as the agent and mounts the directory you run
`sbx env` from:
@z

@x
```yaml
schemaVersion: "1"
agent: claude
workspace: ${{ env.projectDir }}
```
@y
```yaml
schemaVersion: "1"
agent: claude
workspace: ${{ env.projectDir }}
```
@z

@x
With this file saved in your home directory, run:
@y
With this file saved in your home directory, run:
@z

@x
```console
$ cd /projects/web-app
$ sbx env run
```
@y
```console
$ cd /projects/web-app
$ sbx env run
```
@z

@x
The sandbox mounts `/projects/web-app` as its workspace. Run the same command
from `/projects/api`, and it mounts `/projects/api` instead. You don't need a
separate `sbxenv.yaml` in either project.
@y
The sandbox mounts `/projects/web-app` as its workspace. Run the same command
from `/projects/api`, and it mounts `/projects/api` instead. You don't need a
separate `sbxenv.yaml` in either project.
@z

@x
If the project has a `sbxenv.yaml`, `sbx` combines it with your user defaults.
Project settings override individual default values. Lists combine entries
from both files, with matching ports, MCP server names, and additional workspace
targets using the project entry. See the
[merge rules](#combine-team-defaults-and-personal-settings) for details. If you
pass a file or directory path to the command, `sbx` skips `~/.sbxenv.yaml`.
@y
If the project has a `sbxenv.yaml`, `sbx` combines it with your user defaults.
Project settings override individual default values. Lists combine entries
from both files, with matching ports, MCP server names, and additional workspace
targets using the project entry. See the
[merge rules](#combine-team-defaults-and-personal-settings) for details. If you
pass a file or directory path to the command, `sbx` skips `~/.sbxenv.yaml`.
@z

@x
In `~/.sbxenv.yaml`, you can set `workspace` to `${{ env.projectDir }}` or a
subdirectory such as `${{ env.projectDir }}/src`. Other workspace paths
aren't accepted in this file.
@y
In `~/.sbxenv.yaml`, you can set `workspace` to `${{ env.projectDir }}` or a
subdirectory such as `${{ env.projectDir }}/src`. Other workspace paths
aren't accepted in this file.
@z

@x
The user defaults file cannot set `name`. Set the sandbox name in a project
environment file or with `--name`.
@y
The user defaults file cannot set `name`. Set the sandbox name in a project
environment file or with `--name`.
@z

@x
### Reference directories
@y
### Reference directories
@z

@x
You can use `${{ env.projectDir }}` and `${{ env.fileDir }}` in environment
files to insert absolute directory paths. They refer to directories on the
host.
@y
You can use `${{ env.projectDir }}` and `${{ env.fileDir }}` in environment
files to insert absolute directory paths. They refer to directories on the
host.
@z

@x
#### Project directory
@y
#### Project directory
@z

@x
`${{ env.projectDir }}` is the absolute path to your project directory.
`sbx` chooses this directory from the command you run:
@y
`${{ env.projectDir }}` is the absolute path to your project directory.
`sbx` chooses this directory from the command you run:
@z

@x
- `sbx env run`: the directory you run the command from.
- `sbx env run /projects/web-app`: `/projects/web-app`.
- `sbx env run /projects/web-app/custom.yaml`: `/projects/web-app`, the
  directory containing the file.
@y
- `sbx env run`: the directory you run the command from.
- `sbx env run /projects/web-app`: `/projects/web-app`.
- `sbx env run /projects/web-app/custom.yaml`: `/projects/web-app`, the
  directory containing the file.
@z

@x
If you pass several paths, the first one sets the project directory. Every
file loaded by that command uses the same value for `env.projectDir`.
@y
If you pass several paths, the first one sets the project directory. Every
file loaded by that command uses the same value for `env.projectDir`.
@z

@x
Use this reference in shared settings that need to point to each project's
files. For example, `workspace: ${{ env.projectDir }}/src` mounts the `src`
directory in whichever project you select.
@y
Use this reference in shared settings that need to point to each project's
files. For example, `workspace: ${{ env.projectDir }}/src` mounts the `src`
directory in whichever project you select.
@z

@x
#### File directory
@y
#### File directory
@z

@x
`${{ env.fileDir }}` is the absolute path to the directory containing the
environment file where you write the reference. For example, inside
`/shared/environment.yaml`, its value is `/shared`.
@y
`${{ env.fileDir }}` is the absolute path to the directory containing the
environment file where you write the reference. For example, inside
`/shared/environment.yaml`, its value is `/shared`.
@z

@x
Use this reference when an environment file needs to locate files stored
alongside it. For example, suppose your setup script is
`/shared/scripts/setup.sh`. Add this [lifecycle command](#lifecycle) to
`/shared/environment.yaml` to run the script from `/shared`:
@y
Use this reference when an environment file needs to locate files stored
alongside it. For example, suppose your setup script is
`/shared/scripts/setup.sh`. Add this [lifecycle command](#lifecycle) to
`/shared/environment.yaml` to run the script from `/shared`:
@z

@x
```yaml
lifecycle:
  initialize:
    - command: ./scripts/setup.sh
      workdir: ${{ env.fileDir }}
```
@y
```yaml
lifecycle:
  initialize:
    - command: ./scripts/setup.sh
      workdir: ${{ env.fileDir }}
```
@z

@x
The command runs from `/shared`, even if you use this environment file with
a project in another directory.
@y
The command runs from `/shared`, even if you use this environment file with
a project in another directory.
@z

@x
Relative workspace paths already use the directory containing the environment
file. For example, `workspace: ./src` in `/shared/environment.yaml` mounts
`/shared/src`.
@y
Relative workspace paths already use the directory containing the environment
file. For example, `workspace: ./src` in `/shared/environment.yaml` mounts
`/shared/src`.
@z

@x
Both directory references can appear in YAML values, but not in field names
or inside the `args` block.
@y
Both directory references can appear in YAML values, but not in field names
or inside the `args` block.
@z

@x
### Parameterize an environment
@y
### Parameterize an environment
@z

@x
Declare inputs in a top-level `args` block when values need to vary between
uses of the same environment file. Each argument must have exactly one of
`default` or `required: true`:
@y
Declare inputs in a top-level `args` block when values need to vary between
uses of the same environment file. Each argument must have exactly one of
`default` or `required: true`:
@z

@x
```yaml
schemaVersion: "1"
name: web-app
agent: claude
@y
```yaml
schemaVersion: "1"
name: web-app
agent: claude
@z

@x
args:
  channel:
    default: stable
    description: Release channel
    enum:
      - stable
      - beta
  endpoint:
    required: true
    description: API endpoint
  cpus:
    default: "4"
    pattern: "[1-9][0-9]*"
@y
args:
  channel:
    default: stable
    description: Release channel
    enum:
      - stable
      - beta
  endpoint:
    required: true
    description: API endpoint
  cpus:
    default: "4"
    pattern: "[1-9][0-9]*"
@z

@x
env:
  RELEASE_CHANNEL: ${{ env.args.channel }}
  API_ENDPOINT: ${{ env.args.endpoint }}
@y
env:
  RELEASE_CHANNEL: ${{ env.args.channel }}
  API_ENDPOINT: ${{ env.args.endpoint }}
@z

@x
sandboxOptions:
  cpus: ${{ env.args.cpus }}
```
@y
sandboxOptions:
  cpus: ${{ env.args.cpus }}
```
@z

@x
Reference a declared argument as `${{ env.args.NAME }}` anywhere a YAML value
can appear. References can't be used in field names or within the `args` block.
An unquoted reference is interpreted as a YAML value after substitution, so
the `cpus` value in this example becomes an integer. Quote a reference to
preserve it as a string.
@y
Reference a declared argument as `${{ env.args.NAME }}` anywhere a YAML value
can appear. References can't be used in field names or within the `args` block.
An unquoted reference is interpreted as a YAML value after substitution, so
the `cpus` value in this example becomes an integer. Quote a reference to
preserve it as a string.
@z

@x
All `sbx env` commands accept repeatable `--env-arg NAME=VALUE` flags. Values
provided with a flag replace defaults from the environment file:
@y
All `sbx env` commands accept repeatable `--env-arg NAME=VALUE` flags. Values
provided with a flag replace defaults from the environment file:
@z

@x
```console
$ sbx env run --env-arg endpoint=https://api.example.com --env-arg channel=beta
```
@y
```console
$ sbx env run --env-arg endpoint=https://api.example.com --env-arg channel=beta
```
@z

@x
Use `--env-args-file` to load values from a file. Each non-empty, non-comment
line must have the form `NAME=VALUE`:
@y
Use `--env-args-file` to load values from a file. Each non-empty, non-comment
line must have the form `NAME=VALUE`:
@z

@x
```text
# production.args
channel=beta
endpoint=https://api.example.com
```
@y
```text
# production.args
channel=beta
endpoint=https://api.example.com
```
@z

@x
```console
$ sbx env run --env-args-file production.args
```
@y
```console
$ sbx env run --env-args-file production.args
```
@z

@x
You can pass multiple argument files. Later files take precedence over earlier
files, and `--env-arg` flags take precedence over every argument file.
Values can contain `=`, and values in an argument file are read literally
rather than expanded by a shell.
@y
You can pass multiple argument files. Later files take precedence over earlier
files, and `--env-arg` flags take precedence over every argument file.
Values can contain `=`, and values in an argument file are read literally
rather than expanded by a shell.
@z

@x
Argument references and the two directory references are the only variable
expressions expanded in an environment file. Shell-style expressions such as
`${VAR}` aren't expanded from the host environment. Other dollar signs remain
literal, so a value such as `$PATH:/opt/bin` is passed unchanged.
Use `$${{ env.args.NAME }}` to produce the literal text `${{ env.args.NAME }}`. Substituted values aren't expanded a
second time.
@y
Argument references and the two directory references are the only variable
expressions expanded in an environment file. Shell-style expressions such as
`${VAR}` aren't expanded from the host environment. Other dollar signs remain
literal, so a value such as `$PATH:/opt/bin` is passed unchanged.
Use `$${{ env.args.NAME }}` to produce the literal text `${{ env.args.NAME }}`. Substituted values aren't expanded a
second time.
@z

@x
## Common workflows
@y
## Common workflows
@z

@x
The following examples combine environment file fields into configurations you
can adapt for a project.
@y
The following examples combine environment file fields into configurations you
can adapt for a project.
@z

@x
### Add v3 kits
@y
### Add v3 kits
@z

@x
To add mixins to a built-in agent, list the mixins in `kits` and use the
built-in name in `agent`.
@y
To add mixins to a built-in agent, list the mixins in `kits` and use the
built-in name in `agent`.
@z

@x
For example, save this as `web-app-env/v3.sbxenv.yaml` to use a Claude Code
workload with the Playwright mixin:
@y
For example, save this as `web-app-env/v3.sbxenv.yaml` to use a Claude Code
workload with the Playwright mixin:
@z

@x
```yaml
schemaVersion: "1"
name: web-app-v3
agent: claude
workspace: ./web-app
@y
```yaml
schemaVersion: "1"
name: web-app-v3
agent: claude
workspace: ./web-app
@z

@x
kits:
  - docker.io/sbx/playwright:1.61.1
```
@y
kits:
  - docker.io/sbx/playwright:1.61.1
```
@z

@x
From `web-app-env`, run:
@y
From `web-app-env`, run:
@z

@x
```console
$ sbx env run v3.sbxenv.yaml
```
@y
```console
$ sbx env run v3.sbxenv.yaml
```
@z

@x
The `agent` value selects the built-in Claude Code workload.
The `web-app-v3` name creates a separate sandbox.
For other agents, see the
[published v3 workloads](/manuals/sandboxes-cli/use-kits.md#published-v3-workloads).
@y
The `agent` value selects the built-in Claude Code workload.
The `web-app-v3` name creates a separate sandbox.
For other agents, see the
[published v3 workloads](/manuals/sandboxes-cli/use-kits.md#published-v3-workloads).
@z

@x
### Set the launch command
@y
### Set the launch command
@z

@x
Set `entrypoint` and `cmd` to choose what `sbx env run` executes inside the
sandbox. For example, add these fields to your environment file to print two
arguments:
@y
Set `entrypoint` and `cmd` to choose what `sbx env run` executes inside the
sandbox. For example, add these fields to your environment file to print two
arguments:
@z

@x
```yaml
entrypoint: [/usr/bin/printf, '%s\n']
cmd: [default, 'two words']
```
@y
```yaml
entrypoint: [/usr/bin/printf, '%s\n']
cmd: [default, 'two words']
```
@z

@x
```console
$ sbx env run
default
two words
```
@y
```console
$ sbx env run
default
two words
```
@z

@x
Each field is a list of strings. `sbx` appends `cmd` to `entrypoint`, preserving
each item as one argument, including spaces and empty strings. Arguments aren't
interpreted as shell expressions. To run a shell expression, explicitly use a
shell such as `entrypoint: [/bin/sh, -c]`.
@y
Each field is a list of strings. `sbx` appends `cmd` to `entrypoint`, preserving
each item as one argument, including spaces and empty strings. Arguments aren't
interpreted as shell expressions. To run a shell expression, explicitly use a
shell such as `entrypoint: [/bin/sh, -c]`.
@z

@x
Arguments after `--` replace `cmd` for that run and preserve `entrypoint`:
@y
Arguments after `--` replace `cmd` for that run and preserve `entrypoint`:
@z

@x
```console
$ sbx env run -- 'replacement argument'
replacement argument
```
@y
```console
$ sbx env run -- 'replacement argument'
replacement argument
```
@z

@x
Omit a field or set it to `null` to inherit its value from an earlier environment
file, or from the agent's defaults if no file sets it. Set a field to `[]` to
clear it. The combined command must still start with a non-empty executable.
When you combine files, later `entrypoint` and `cmd` lists replace earlier lists
instead of adding to them.
@y
Omit a field or set it to `null` to inherit its value from an earlier environment
file, or from the agent's defaults if no file sets it. Set a field to `[]` to
clear it. The combined command must still start with a non-empty executable.
When you combine files, later `entrypoint` and `cmd` lists replace earlier lists
instead of adding to them.
@z

@x
These settings apply only to `sbx env run`. They don't change the published kit,
its saved launcher, `sbx env exec`, or the sandbox's PID 1. With `--detach`, `run`
starts only the sandbox and doesn't execute the launch command. You can't combine
`--detach` with arguments after `--`.
@y
These settings apply only to `sbx env run`. They don't change the published kit,
its saved launcher, `sbx env exec`, or the sandbox's PID 1. With `--detach`, `run`
starts only the sandbox and doesn't execute the launch command. You can't combine
`--detach` with arguments after `--`.
@z

@x
In a cloud sandbox, a launch override or arguments after `--` start a fresh
session. Detaching and reconnecting to the agent requires the default launch
command with no extra arguments.
@y
In a cloud sandbox, a launch override or arguments after `--` start a fresh
session. Detaching and reconnecting to the agent requires the default launch
command with no extra arguments.
@z

@x
### Combine team defaults and personal settings
@y
### Combine team defaults and personal settings
@z

@x
Keep the shared configuration in a version-controlled environment directory
outside the mounted workspace. Put machine-specific settings in a file excluded
from version control. For example, commit `base.sbxenv.yaml` beside the
`web-app` directory:
@y
Keep the shared configuration in a version-controlled environment directory
outside the mounted workspace. Put machine-specific settings in a file excluded
from version control. For example, commit `base.sbxenv.yaml` beside the
`web-app` directory:
@z

@x
```yaml
schemaVersion: "1"
name: web-app
agent: claude
workspace: ./web-app
@y
```yaml
schemaVersion: "1"
name: web-app
agent: claude
workspace: ./web-app
@z

@x
env:
  NODE_ENV: development
@y
env:
  NODE_ENV: development
@z

@x
sandboxOptions:
  cpus: 4
  memory: 8g
```
@y
sandboxOptions:
  cpus: 4
  memory: 8g
```
@z

@x
Add `local.sbxenv.yaml` to `.gitignore`, then use it for personal settings:
@y
Add `local.sbxenv.yaml` to `.gitignore`, then use it for personal settings:
@z

@x
```yaml
env:
  LOG_LEVEL: debug
@y
```yaml
env:
  LOG_LEVEL: debug
@z

@x
sandboxOptions:
  memory: 12g
```
@y
sandboxOptions:
  memory: 12g
```
@z

@x
Pass both files in merge order:
@y
Pass both files in merge order:
@z

@x
```console
$ sbx env run base.sbxenv.yaml local.sbxenv.yaml
```
@y
```console
$ sbx env run base.sbxenv.yaml local.sbxenv.yaml
```
@z

@x
In this example, the sandbox has four CPUs, 12 GB of memory, and both
environment variables. Each relative workspace path resolves from the directory
of the file that declares it.
@y
In this example, the sandbox has four CPUs, 12 GB of memory, and both
environment variables. Each relative workspace path resolves from the directory
of the file that declares it.
@z

@x
#### Merge rules
@y
#### Merge rules
@z

@x
Files merge in the order you pass them. Later scalar values override earlier
values, while nested mappings combine by key. Most lists append entries from each file.
The exceptions are:
@y
Files merge in the order you pass them. Later scalar values override earlier
values, while nested mappings combine by key. Most lists append entries from each file.
The exceptions are:
@z

@x
- `ports`, `mcp.servers`, and `additionalWorkspaces`: matching entries use the
  last entry, as described in [Override a list entry](#override-a-list-entry).
- `kits`: entries with the same source merge their arguments by key. Later
  argument values take precedence; other arguments are preserved.
- `entrypoint` and `cmd`: later lists replace earlier lists. See
  [Set the launch command](#set-the-launch-command) for inheritance and clearing.
@y
- `ports`, `mcp.servers`, and `additionalWorkspaces`: matching entries use the
  last entry, as described in [Override a list entry](#override-a-list-entry).
- `kits`: entries with the same source merge their arguments by key. Later
  argument values take precedence; other arguments are preserved.
- `entrypoint` and `cmd`: later lists replace earlier lists. See
  [Set the launch command](#set-the-launch-command) for inheritance and clearing.
@z

@x
#### Override a list entry
@y
#### Override a list entry
@z

@x
To override a port, MCP server, or additional workspace, declare a matching
entry later in the file or in a later file. The last entry replaces the whole
earlier entry and keeps its first position in the list. Entries that don't
match are kept as separate entries.
@y
To override a port, MCP server, or additional workspace, declare a matching
entry later in the file or in a later file. The last entry replaces the whole
earlier entry and keeps its first position in the list. Entries that don't
match are kept as separate entries.
@z

@x
For example, change the host port for sandbox port `8080` in your personal
settings:
@y
For example, change the host port for sandbox port `8080` in your personal
settings:
@z

@x
```yaml
# base.sbxenv.yaml
ports:
  - sandbox: 8080
    host: 3000
```
@y
```yaml
# base.sbxenv.yaml
ports:
  - sandbox: 8080
    host: 3000
```
@z

@x
```yaml
# local.sbxenv.yaml
ports:
  - sandbox: 8080
    host: 4000
```
@y
```yaml
# local.sbxenv.yaml
ports:
  - sandbox: 8080
    host: 4000
```
@z

@x
With `base.sbxenv.yaml` loaded first, the result is one port entry that publishes
sandbox port `8080` on host port `4000`.
@y
With `base.sbxenv.yaml` loaded first, the result is one port entry that publishes
sandbox port `8080` on host port `4000`.
@z

@x
Include every field you want to keep in the replacement. Omitted fields use
their defaults: omitting `host` in this example selects an ephemeral host port.
Similarly, omitting `readOnly` from a replacement workspace makes it writable.
@y
Include every field you want to keep in the replacement. Omitted fields use
their defaults: omitting `host` in this example selects an ephemeral host port.
Similarly, omitting `readOnly` from a replacement workspace makes it writable.
@z

@x
`sbx` uses these fields to decide whether entries match:
@y
`sbx` uses these fields to decide whether entries match:
@z

@x
| List | Matching fields |
| --- | --- |
| `ports` | Sandbox port and effective protocol |
| `mcp.servers` | Exact server name |
| `additionalWorkspaces` | Container target: the explicit `target`, or the resolved host path when `target` is omitted |
@y
| List | Matching fields |
| --- | --- |
| `ports` | Sandbox port and effective protocol |
| `mcp.servers` | Exact server name |
| `additionalWorkspaces` | Container target: the explicit `target`, or the resolved host path when `target` is omitted |
@z

@x
Port protocol names are case-insensitive. An omitted protocol uses `tcp4`, or
`tcp6` for an IPv6 `hostIP`. Different protocols, such as `tcp` and `tcp4`,
remain separate.
@y
Port protocol names are case-insensitive. An omitted protocol uses `tcp4`, or
`tcp6` for an IPv6 `hostIP`. Different protocols, such as `tcp` and `tcp4`,
remain separate.
@z

@x
On macOS, an implicit workspace target uses the stored host-path casing when
available. Explicit targets remain case-sensitive.
@y
On macOS, an implicit workspace target uses the stored host-path casing when
available. Explicit targets remain case-sensitive.
@z

@x
Each source file must contain valid fields and values before merging. A later
override can't repair an invalid value in an earlier file. This also applies
to [user defaults](#set-user-defaults) loaded from `~/.sbxenv.yaml`.
@y
Each source file must contain valid fields and values before merging. A later
override can't repair an invalid value in an earlier file. This also applies
to [user defaults](#set-user-defaults) loaded from `~/.sbxenv.yaml`.
@z

@x
### Work across multiple repositories
@y
### Work across multiple repositories
@z

@x
Mount related repositories alongside the primary project when the agent needs
to coordinate changes or consult shared code and documentation:
@y
Mount related repositories alongside the primary project when the agent needs
to coordinate changes or consult shared code and documentation:
@z

@x
```yaml
# sbxenv.yaml in the directory above the repositories
schemaVersion: "1"
name: web-platform
agent: codex
@y
```yaml
# sbxenv.yaml in the directory above the repositories
schemaVersion: "1"
name: web-platform
agent: codex
@z

@x
workspace: ./web-app
@y
workspace: ./web-app
@z

@x
additionalWorkspaces:
  - path: ./shared-components
  - path: ./architecture-docs
    readOnly: true
```
@y
additionalWorkspaces:
  - path: ./shared-components
  - path: ./architecture-docs
    readOnly: true
```
@z

@x
The agent starts in `web-app`, can modify `shared-components`, and can read
`architecture-docs` without changing it. The environment file stays outside all
three workspaces. Relative paths resolve from the directory of the
environment file that declares them. Additional workspaces are mounted directly
even when the primary workspace uses clone mode.
@y
The agent starts in `web-app`, can modify `shared-components`, and can read
`architecture-docs` without changing it. The environment file stays outside all
three workspaces. Relative paths resolve from the directory of the
environment file that declares them. Additional workspaces are mounted directly
even when the primary workspace uses clone mode.
@z

@x
### Reuse an environment in automation
@y
### Reuse an environment in automation
@z

@x
Use the same committed environment for interactive development and automated
tasks. Developers attach to the agent with `run`:
@y
Use the same committed environment for interactive development and automated
tasks. Developers attach to the agent with `run`:
@z

@x
```console
$ sbx env run
```
@y
```console
$ sbx env run
```
@z

@x
Automation can create the sandbox without attaching, run commands in it, and
remove it afterward:
@y
Automation can create the sandbox without attaching, run commands in it, and
remove it afterward:
@z

@x
```console
$ sbx env create --force
$ sbx env exec -- npm test
$ sbx env rm --force
```
@y
```console
$ sbx env create --force
$ sbx env exec -- npm test
$ sbx env rm --force
```
@z

@x
For `create` and `run`, `--force` approves the plan for that invocation without
recording consent for later invocations. Use the flag for each unattended `create` or
`run`. For `rm`, `--force` approves the destroy plan and removes the sandbox even
when it is in use. For unattended cloud runs, use `run --detach` to start the
sandbox without attaching to an interactive agent.
@y
For `create` and `run`, `--force` approves the plan for that invocation without
recording consent for later invocations. Use the flag for each unattended `create` or
`run`. For `rm`, `--force` approves the destroy plan and removes the sandbox even
when it is in use. For unattended cloud runs, use `run --detach` to start the
sandbox without attaching to an interactive agent.
@z

@x
Commands and vault references under `secrets` resolve on the host, so the
automation runner must provide the referenced tools and authentication. The
secret values remain outside the environment file.
@y
Commands and vault references under `secrets` resolve on the host, so the
automation runner must provide the referenced tools and authentication. The
secret values remain outside the environment file.
@z

@x
## Review an environment plan
@y
## Review an environment plan
@z

@x
`sbx env create`, `sbx env run`, and `sbx env rm` show the changes an
environment makes outside its sandbox and ask for approval before applying
them. The plan includes host commands, credentials, bindings,
MCP registrations, directories, kits, published ports, sandbox options, and
environment variables.
@y
`sbx env create`, `sbx env run`, and `sbx env rm` show the changes an
environment makes outside its sandbox and ask for approval before applying
them. The plan includes host commands, credentials, bindings,
MCP registrations, directories, kits, published ports, sandbox options, and
environment variables.
@z

@x
Run `sbx env plan` to inspect the apply plan without changing, approving, or
recording anything:
@y
Run `sbx env plan` to inspect the apply plan without changing, approving, or
recording anything:
@z

@x
```console
$ sbx env plan
```
@y
```console
$ sbx env plan
```
@z

@x
The plan compares the environment file with the environment's last applied
state and the resources on the host. It omits resources that are unchanged and
already approved. Literal secret values appear as SHA-256 digests. Secret
references, host commands, environment variables, ports, paths, and binding
domains remain visible so you can review them.
@y
The plan compares the environment file with the environment's last applied
state and the resources on the host. It omits resources that are unchanged and
already approved. Literal secret values appear as SHA-256 digests. Secret
references, host commands, environment variables, ports, paths, and binding
domains remain visible so you can review them.
@z

@x
Changes appear under the same keys and nesting as the environment file.
For example, this plan changes `GOFLAGS` from `-mod=mod` to `-mod=readonly`:
@y
Changes appear under the same keys and nesting as the environment file.
For example, this plan changes `GOFLAGS` from `-mod=mod` to `-mod=readonly`:
@z

@x
```text
   env:
~    GOFLAGS: -mod=mod -> -mod=readonly
```
@y
```text
   env:
~    GOFLAGS: -mod=mod -> -mod=readonly
```
@z

@x
Read the symbol beside each entry before approving the plan:
@y
Read the symbol beside each entry before approving the plan:
@z

@x
| Symbol | Effect of applying the entry |
| ------ | ---------------------------- |
| `+` | Add a resource |
| `~` | Change a resource |
| `-` | Destroy a resource |
| `>` | Run a host command again |
| `!` | Stop tracking a resource that is no longer declared, without deleting it |
@y
| Symbol | Effect of applying the entry |
| ------ | ---------------------------- |
| `+` | Add a resource |
| `~` | Change a resource |
| `-` | Destroy a resource |
| `>` | Run a host command again |
| `!` | Stop tracking a resource that is no longer declared, without deleting it |
@z

@x
Interactive approval is recorded for the environment under the `sbx` state
directory. Plans without host commands apply silently on later invocations until
the environment changes or a resource is missing. An approval provided with
`--force` applies only to that invocation.
@y
Interactive approval is recorded for the environment under the `sbx` state
directory. Plans without host commands apply silently on later invocations until
the environment changes or a resource is missing. An approval provided with
`--force` applies only to that invocation.
@z

@x
### Approve or skip host commands
@y
### Approve or skip host commands
@z

@x
Plans containing lifecycle commands, credential `command` sources, or local MCP
commands require approval for every invocation by default, even when the command
text hasn't changed. Approve one invocation with `--force`, skip lifecycle and
MCP commands with `--skip-host-commands`, or turn on
[`env.rememberHostCommands`](settings.md#envrememberhostcommands) to remember
approval until the commands change:
@y
Plans containing lifecycle commands, credential `command` sources, or local MCP
commands require approval for every invocation by default, even when the command
text hasn't changed. Approve one invocation with `--force`, skip lifecycle and
MCP commands with `--skip-host-commands`, or turn on
[`env.rememberHostCommands`](settings.md#envrememberhostcommands) to remember
approval until the commands change:
@z

@x
```console
$ sbx settings set env.rememberHostCommands true
```
@y
```console
$ sbx settings set env.rememberHostCommands true
```
@z

@x
To run an environment without lifecycle or local MCP commands, use:
@y
To run an environment without lifecycle or local MCP commands, use:
@z

@x
```console
$ sbx env run --skip-host-commands
```
@y
```console
$ sbx env run --skip-host-commands
```
@z

@x
The flag also disables previously approved MCP commands before asking you to
approve the plan. They remain disabled even if you cancel the plan or restart
the daemon. To enable them again, run `sbx env run` without the flag and approve
the plan. Credential `command` sources still run when their secrets are needed.
@y
The flag also disables previously approved MCP commands before asking you to
approve the plan. They remain disabled even if you cancel the plan or restart
the daemon. To enable them again, run `sbx env run` without the flag and approve
the plan. Credential `command` sources still run when their secrets are needed.
@z

@x
## Recover after losing environment state
@y
## Recover after losing environment state
@z

@x
If `sbx env run` reports that a local sandbox "agrees with everything this
environment declares" but "nothing was done", the sandbox still exists, but
`sbx` cannot verify that it belongs to this environment. This can happen after
an upgrade or state reset loses the environment's records.
@y
If `sbx env run` reports that a local sandbox "agrees with everything this
environment declares" but "nothing was done", the sandbox still exists, but
`sbx` cannot verify that it belongs to this environment. This can happen after
an upgrade or state reset loses the environment's records.
@z

@x
To keep using that sandbox without deleting and recreating it, run
`sbx env run` in an interactive terminal with the same environment file paths
and sandbox name. The command asks whether to adopt the sandbox. Confirm only
if this is the sandbox you want the environment to manage, then review and
approve the environment plan. Later runs recognize that sandbox, and
`sbx env rm` can remove it.
@y
To keep using that sandbox without deleting and recreating it, run
`sbx env run` in an interactive terminal with the same environment file paths
and sandbox name. The command asks whether to adopt the sandbox. Confirm only
if this is the sandbox you want the environment to manage, then review and
approve the environment plan. Later runs recognize that sandbox, and
`sbx env rm` can remove it.
@z

@x
For an automated run that fails with this error, complete this recovery
interactively before retrying the automation. `--force` approves the plan but
doesn't confirm adoption. Only `sbx env run` offers adoption, and only when the
sandbox matches the environment's declarations.
@y
For an automated run that fails with this error, complete this recovery
interactively before retrying the automation. `--force` approves the plan but
doesn't confirm adoption. Only `sbx env run` offers adoption, and only when the
sandbox matches the environment's declarations.
@z

@x
## Update an environment
@y
## Update an environment
@z

@x
Changes to `env` take effect in new agent sessions. When you reconnect to
a running cloud agent, the process keeps its existing environment. For local
sandboxes, `sbx env run` also applies changes to declared MCP servers.
@y
Changes to `env` take effect in new agent sessions. When you reconnect to
a running cloud agent, the process keeps its existing environment. For local
sandboxes, `sbx env run` also applies changes to declared MCP servers.
@z

@x
Changes to kits, secrets, bindings, and resource limits take effect at
creation. The same applies to local mounts, ports, and other sandbox creation
options. Save your work, remove the environment, and recreate it to apply
those changes.
@y
Changes to kits, secrets, bindings, and resource limits take effect at
creation. The same applies to local mounts, ports, and other sandbox creation
options. Save your work, remove the environment, and recreate it to apply
those changes.
@z

@x
Changes to `entrypoint` and `cmd` take effect on each `sbx env run` without
recreating the sandbox. If you also change `agent`, recreate the environment
before using a partial launch override that inherits defaults from that agent.
Equivalent agent names and aliases don't require recreation.
@y
Changes to `entrypoint` and `cmd` take effect on each `sbx env run` without
recreating the sandbox. If you also change `agent`, recreate the environment
before using a partial launch override that inherits defaults from that agent.
Equivalent agent names and aliases don't require recreation.
@z

@x
## Remove an environment
@y
## Remove an environment
@z

@x
Run `sbx env rm` with the files you used to create the sandbox. Review the
destroy plan before approving removal.
@y
Run `sbx env rm` with the files you used to create the sandbox. Review the
destroy plan before approving removal.
@z

@x
Before running `sbx --cloud env rm`, copy your work out or push your commits. Removal deletes the sandbox and the secrets the environment
provisioned. Credentials inherited from the cloud secret store remain
available.
@y
Before running `sbx --cloud env rm`, copy your work out or push your commits. Removal deletes the sandbox and the secrets the environment
provisioned. Credentials inherited from the cloud secret store remain
available.
@z

@x
For a local environment, stop the sandbox with `sbx stop <SANDBOX_NAME>`
before running `sbx env rm`. To remove a running sandbox and skip approval,
use `sbx env rm --force`. The destroy plan includes all secrets and registry
credentials at the sandbox's scope, including any the file no longer
declares. Removal also deletes local MCP commands registered by the
environment. Host-global remote MCP registrations remain available to other
sandboxes.
@y
For a local environment, stop the sandbox with `sbx stop <SANDBOX_NAME>`
before running `sbx env rm`. To remove a running sandbox and skip approval,
use `sbx env rm --force`. The destroy plan includes all secrets and registry
credentials at the sandbox's scope, including any the file no longer
declares. Removal also deletes local MCP commands registered by the
environment. Host-global remote MCP registrations remain available to other
sandboxes.
@z

@x
Global credential bindings remain unless you pass
[`--prune-bindings`](#bindings).
@y
Global credential bindings remain unless you pass
[`--prune-bindings`](#bindings).
@z

@x
### Clean up after a failed create
@y
### Clean up after a failed create
@z

@x
If cloud creation reports an unresolved request, retry the same command with
the original declaration and credentials within 23 hours of the first request.
Keep the local journal and follow the recovery message. The CLI blocks removal
until the request is resolved.
@y
If cloud creation reports an unresolved request, retry the same command with
the original declaration and credentials within 23 hours of the first request.
Keep the local journal and follow the recovery message. The CLI blocks removal
until the request is resolved.
@z

@x
For local environments, secret provisioning, binding updates, and MCP server registration occur before
the sandbox is created. If sandbox creation fails, scoped secrets remain, and
bindings and MCP registrations may also remain. Run `sbx env rm` with the same
paths to remove the scoped secrets. Pass `--prune-bindings` if you also want to
remove the declared global bindings. Remote MCP registrations remain after
cleanup. If an environment MCP command registration cannot be removed, follow
[Recover a conflicting MCP registration](#recover-a-conflicting-mcp-registration).
@y
For local environments, secret provisioning, binding updates, and MCP server registration occur before
the sandbox is created. If sandbox creation fails, scoped secrets remain, and
bindings and MCP registrations may also remain. Run `sbx env rm` with the same
paths to remove the scoped secrets. Pass `--prune-bindings` if you also want to
remove the declared global bindings. Remote MCP registrations remain after
cleanup. If an environment MCP command registration cannot be removed, follow
[Recover a conflicting MCP registration](#recover-a-conflicting-mcp-registration).
@z

@x
## File reference
@y
## File reference
@z

@x
### Top-level fields
@y
### Top-level fields
@z

@x
The same schema describes both targets. Fields marked *local only* configure
features of the local runtime. For cloud sandboxes, use the cloud CLI to
[expose a port](../cloud/usage.md#expose-a-port) or
[load an MCP server](../cloud/usage.md#load-an-mcp-server).
@y
The same schema describes both targets. Fields marked *local only* configure
features of the local runtime. For cloud sandboxes, use the cloud CLI to
[expose a port](../cloud/usage.md#expose-a-port) or
[load an MCP server](../cloud/usage.md#load-an-mcp-server).
@z

@x
| Field                  | Type             | Required | Default                        | Description                                                                     |
| ---------------------- | ---------------- | -------- | ------------------------------ | ------------------------------------------------------------------------------- |
| `schemaVersion`        | string           | Yes      | None                           | Schema version. The supported value is `"1"`                                   |
| `name`                 | string           | No       | Agent and workspace or project directory name | Sandbox name, overridden by `--name`                                                                    |
| `agent`                | string           | Yes      | None                           | Built-in agent or the name of an agent kit                                      |
| `entrypoint` | list of strings | No | Agent default | Launch executable and fixed arguments for `run`. See [Set the launch command](#set-the-launch-command) |
| `cmd` | list of strings | No | Agent default | Default arguments appended to `entrypoint`; arguments after `--` replace this list |
| `args`                 | map              | No       | None                           | Environment arguments. See [`args`](#args)                                      |
| `kits`                 | list             | No       | None                           | Kits to install at creation. See [`kits`](#kits)                                 |
| `workspace`            | string or object | No       | No host mount                  | Local only. Primary workspace. See [`workspace`](#workspace)                                |
| `additionalWorkspaces` | list             | No       | None                           | Local only. Extra directories to mount. See [`additionalWorkspaces`](#additionalworkspaces) |
| `mounts` | map of strings | No | None | Local only. Host directories for kit-declared mounts. See [`mounts`](#mounts) |
| `env`                  | map of strings   | No       | None                           | Environment variables for the sandbox                                           |
| `sandboxOptions`       | object           | No       | None                           | Creation options. See [`sandboxOptions`](#sandboxoptions)                        |
| `secrets`              | map              | No       | None                           | Service credentials. See [`secrets`](#secrets)                                  |
| `bindings`             | map              | No       | None                           | Credential injection approvals. See [`bindings`](#bindings)                     |
| `registries`           | map              | No       | None                           | Local only. Registry pull credentials. See [`registries`](#registries)                      |
| `mcp`                  | object           | No       | None                           | Local only. MCP servers. See [`mcp`](#mcp)                                                  |
| `ports`                | list             | No       | None                           | Local only. Port mappings. See [`ports`](#ports)                                            |
| `lifecycle`            | object           | No       | None                           | Host commands. See [`lifecycle`](#lifecycle)                                    |
@y
| Field                  | Type             | Required | Default                        | Description                                                                     |
| ---------------------- | ---------------- | -------- | ------------------------------ | ------------------------------------------------------------------------------- |
| `schemaVersion`        | string           | Yes      | None                           | Schema version. The supported value is `"1"`                                   |
| `name`                 | string           | No       | Agent and workspace or project directory name | Sandbox name, overridden by `--name`                                                                    |
| `agent`                | string           | Yes      | None                           | Built-in agent or the name of an agent kit                                      |
| `entrypoint` | list of strings | No | Agent default | Launch executable and fixed arguments for `run`. See [Set the launch command](#set-the-launch-command) |
| `cmd` | list of strings | No | Agent default | Default arguments appended to `entrypoint`; arguments after `--` replace this list |
| `args`                 | map              | No       | None                           | Environment arguments. See [`args`](#args)                                      |
| `kits`                 | list             | No       | None                           | Kits to install at creation. See [`kits`](#kits)                                 |
| `workspace`            | string or object | No       | No host mount                  | Local only. Primary workspace. See [`workspace`](#workspace)                                |
| `additionalWorkspaces` | list             | No       | None                           | Local only. Extra directories to mount. See [`additionalWorkspaces`](#additionalworkspaces) |
| `mounts` | map of strings | No | None | Local only. Host directories for kit-declared mounts. See [`mounts`](#mounts) |
| `env`                  | map of strings   | No       | None                           | Environment variables for the sandbox                                           |
| `sandboxOptions`       | object           | No       | None                           | Creation options. See [`sandboxOptions`](#sandboxoptions)                        |
| `secrets`              | map              | No       | None                           | Service credentials. See [`secrets`](#secrets)                                  |
| `bindings`             | map              | No       | None                           | Credential injection approvals. See [`bindings`](#bindings)                     |
| `registries`           | map              | No       | None                           | Local only. Registry pull credentials. See [`registries`](#registries)                      |
| `mcp`                  | object           | No       | None                           | Local only. MCP servers. See [`mcp`](#mcp)                                                  |
| `ports`                | list             | No       | None                           | Local only. Port mappings. See [`ports`](#ports)                                            |
| `lifecycle`            | object           | No       | None                           | Host commands. See [`lifecycle`](#lifecycle)                                    |
@z

@x
### `args`
@y
### `args`
@z

@x
`args` maps argument names to their declarations. Names must start with a
letter or underscore and can contain letters, numbers, underscores, and
hyphens. Each declaration must set exactly one of `default` or `required:
true`.
@y
`args` maps argument names to their declarations. Names must start with a
letter or underscore and can contain letters, numbers, underscores, and
hyphens. Each declaration must set exactly one of `default` or `required:
true`.
@z

@x
| Field         | Type            | Default | Description                                                       |
| ------------- | --------------- | ------- | ----------------------------------------------------------------- |
| `default`     | string          | None    | Value used when the command doesn't supply the argument           |
| `required`    | boolean         | `false` | Require the command to supply the argument                         |
| `description` | string          | None    | Explanation shown in command output                               |
| `enum`        | list of strings | None    | Values accepted for the argument                                  |
| `pattern`     | string          | None    | Go (`RE2`) expression matched against the complete argument value |
@y
| Field         | Type            | Default | Description                                                       |
| ------------- | --------------- | ------- | ----------------------------------------------------------------- |
| `default`     | string          | None    | Value used when the command doesn't supply the argument           |
| `required`    | boolean         | `false` | Require the command to supply the argument                         |
| `description` | string          | None    | Explanation shown in command output                               |
| `enum`        | list of strings | None    | Values accepted for the argument                                  |
| `pattern`     | string          | None    | Go (`RE2`) expression matched against the complete argument value |
@z

@x
`enum` and `pattern` can't be used together.
@y
`enum` and `pattern` can't be used together.
@z

@x
### `kits`
@y
### `kits`
@z

@x
`kits` accepts local directories, ZIP archives, OCI registry references, and
Git URLs prefixed with `git+https://` or `git+ssh://`. Kits can install tools,
configure the sandbox, and give the agent project-specific instructions.
To add mixins to built-in agents, see
[Add v3 kits](#add-v3-kits).
@y
`kits` accepts local directories, ZIP archives, OCI registry references, and
Git URLs prefixed with `git+https://` or `git+ssh://`. Kits can install tools,
configure the sandbox, and give the agent project-specific instructions.
To add mixins to built-in agents, see
[Add v3 kits](#add-v3-kits).
@z

@x
An environment file selects kits and configures a sandbox's host resources.
A kit descriptor defines the package itself. The environment file's
`schemaVersion` is independent of the schema version in a kit descriptor.
@y
An environment file selects kits and configures a sandbox's host resources.
A kit descriptor defines the package itself. The environment file's
`schemaVersion` is independent of the schema version in a kit descriptor.
@z

@x
Explicit relative paths resolve from the directory of the environment file
that declares them. These include `.`, `..`, paths that start with `./` or
`../`, and relative paths that end in `.zip`. Bare references such as
`organization/kit` remain registry references.
@y
Explicit relative paths resolve from the directory of the environment file
that declares them. These include `.`, `..`, paths that start with `./` or
`../`, and relative paths that end in `.zip`. Bare references such as
`organization/kit` remain registry references.
@z

@x
Use an object entry to pass arguments to a kit. Set `source` to the kit
reference and map the kit's argument names to values under `args`:
@y
Use an object entry to pass arguments to a kit. Set `source` to the kit
reference and map the kit's argument names to values under `args`:
@z

@x
```yaml
kits:
  - source: ./kits/tool
    args:
      version: ${{ env.args.channel }}
```
@y
```yaml
kits:
  - source: ./kits/tool
    args:
      version: ${{ env.args.channel }}
```
@z

@x
Remote kit sources must match the
[`kit.allowedSources`](settings.md#kitallowedsources) setting. Docker Hub is
allowed by default. To use Git kits from `docker/sbx-kits-contrib`, add its
source:
@y
Remote kit sources must match the
[`kit.allowedSources`](settings.md#kitallowedsources) setting. Docker Hub is
allowed by default. To use Git kits from `docker/sbx-kits-contrib`, add its
source:
@z

@x
```console
$ sbx settings set kit.allowedSources '["docker.io/","github.com/docker/"]'
```
@y
```console
$ sbx settings set kit.allowedSources '["docker.io/","github.com/docker/"]'
```
@z

@x
The setting replaces the complete allowlist, so include any existing sources
you want to keep. For reproducible setup, pin Git kits with the `ref` URL
parameter and OCI kits with an immutable tag or digest.
@y
The setting replaces the complete allowlist, so include any existing sources
you want to keep. For reproducible setup, pin Git kits with the `ref` URL
parameter and OCI kits with an immutable tag or digest.
@z

@x
### `workspace`
@y
### `workspace`
@z

@x
When specified as a string, `workspace` is the path. Use the object form for
clone mode. Omit `workspace` to create a sandbox without a host bind mount. Set
`workspace: .` to mount the directory that contains the environment file
that declares it.
@y
When specified as a string, `workspace` is the path. Use the object form for
clone mode. Omit `workspace` to create a sandbox without a host bind mount. Set
`workspace: .` to mount the directory that contains the environment file
that declares it.
@z

@x
For local sandboxes, workspace paths must satisfy the
[host mount restrictions](settings.md#mountsallowsensitivestate) and any
[organization filesystem policy](../../ai-governance/organization/policies/filesystem.md).
A policy can block a mount based on its host path and whether it needs read or
write access. These checks also apply to `additionalWorkspaces`, including
read-only mounts, and explicit kit `mounts` bindings.
@y
For local sandboxes, workspace paths must satisfy the
[host mount restrictions](settings.md#mountsallowsensitivestate) and any
[organization filesystem policy](../../ai-governance/organization/policies/filesystem.md).
A policy can block a mount based on its host path and whether it needs read or
write access. These checks also apply to `additionalWorkspaces`, including
read-only mounts, and explicit kit `mounts` bindings.
@z

@x
For environment file placement and write protection, see
[Protect the environment file](#protect-the-environment-file).
@y
For environment file placement and write protection, see
[Protect the environment file](#protect-the-environment-file).
@z

@x
| Field   | Type    | Required | Default | Description                                                     |
| ------- | ------- | -------- | ------- | --------------------------------------------------------------- |
| `path`  | string  | Yes      | None    | Workspace directory. Relative paths resolve from the declaring file's directory |
| `clone` | boolean | No       | `false` | Use a private clone, equivalent to `sbx create --clone`          |
@y
| Field   | Type    | Required | Default | Description                                                     |
| ------- | ------- | -------- | ------- | --------------------------------------------------------------- |
| `path`  | string  | Yes      | None    | Workspace directory. Relative paths resolve from the declaring file's directory |
| `clone` | boolean | No       | `false` | Use a private clone, equivalent to `sbx create --clone`          |
@z

@x
You can override `workspace.clone` for one `create` or `run` invocation with
`--clone` or `--clone=false`.
@y
You can override `workspace.clone` for one `create` or `run` invocation with
`--clone` or `--clone=false`.
@z

@x
### `additionalWorkspaces`
@y
### `additionalWorkspaces`
@z

@x
Each additional workspace is mounted after the primary workspace. Relative
paths resolve from the directory of the environment file that declares them.
@y
Each additional workspace is mounted after the primary workspace. Relative
paths resolve from the directory of the environment file that declares them.
@z

@x
| Field      | Type    | Required | Default                      | Description                            |
| ---------- | ------- | -------- | ---------------------------- | -------------------------------------- |
| `path`     | string  | Yes      | None                         | Directory to mount                     |
| `target`   | string  | No       | Host path inside the sandbox | Absolute POSIX path inside the sandbox |
| `readOnly` | boolean | No       | `false`                      | Mount the directory read-only          |
@y
| Field      | Type    | Required | Default                      | Description                            |
| ---------- | ------- | -------- | ---------------------------- | -------------------------------------- |
| `path`     | string  | Yes      | None                         | Directory to mount                     |
| `target`   | string  | No       | Host path inside the sandbox | Absolute POSIX path inside the sandbox |
| `readOnly` | boolean | No       | `false`                      | Mount the directory read-only          |
@z

@x
For example, mount a shared library directory read-only at a chosen path:
@y
For example, mount a shared library directory read-only at a chosen path:
@z

@x
```yaml
workspace: .
additionalWorkspaces:
  - path: ../shared-libs
    target: /workspace/libs
    readOnly: true
```
@y
```yaml
workspace: .
additionalWorkspaces:
  - path: ../shared-libs
    target: /workspace/libs
    readOnly: true
```
@z

@x
Omit `target` to use the host path inside the sandbox. The same
[target restrictions](../usage.md#multiple-workspaces) apply as with
`sbx create` and `sbx run`.
@y
Omit `target` to use the host path inside the sandbox. The same
[target restrictions](../usage.md#multiple-workspaces) apply as with
`sbx create` and `sbx run`.
@z

@x
### `mounts`
@y
### `mounts`
@z

@x
`mounts` selects host directories for
[kit-declared host mounts](/manuals/sandboxes-cli/use-kits.md#choose-directories-for-kit-host-mounts)
in local sandboxes. Map each kit-declared sandbox path to an existing host
directory. Relative host paths resolve from the environment file that declares
them:
@y
`mounts` selects host directories for
[kit-declared host mounts](/manuals/sandboxes-cli/use-kits.md#choose-directories-for-kit-host-mounts)
in local sandboxes. Map each kit-declared sandbox path to an existing host
directory. Relative host paths resolve from the environment file that declares
them:
@z

@x
```yaml
mounts:
  /home/agent/history: ./history
```
@y
```yaml
mounts:
  /home/agent/history: ./history
```
@z

@x
The target must match a `host-mount@1` path declared by one of the selected
kits. Bindings take effect when the sandbox is created.
@y
The target must match a `host-mount@1` path declared by one of the selected
kits. Bindings take effect when the sandbox is created.
@z

@x
### `sandboxOptions`
@y
### `sandboxOptions`
@z

@x
`cpus` and `memory` apply to both targets. For a cloud sandbox, the requested resources must match a [cloud size](../cloud/usage.md#choose-resources-and-platform).
The other options below configure local sandboxes.
@y
`cpus` and `memory` apply to both targets. For a cloud sandbox, the requested resources must match a [cloud size](../cloud/usage.md#choose-resources-and-platform).
The other options below configure local sandboxes.
@z

@x
| Field         | Type            | Default  | Description                                           |
| ------------- | --------------- | -------- | ----------------------------------------------------- |
| `template`    | string          | None     | Custom sandbox template image                         |
| `memory`      | string          | None     | Memory limit, such as `8g` or `512m`                   |
| `cpus`        | integer         | `0`      | Number of CPUs. `0` selects the host default            |
| `pullPolicy`  | string          | `always` | Image pull policy: `always`, `missing`, or `never`     |
| `profile`     | string          | None     | Governance profile name                               |
| `skills`      | string          | Daemon default | Shared agent skills store access: `off`, `readonly`, or `readwrite` |
| `display`     | boolean         | `false`  | Provision a display socket for graphical applications |
| `fuse`        | boolean         | `sandbox.fuse` setting | Mount FUSE filesystems; local only |
| `gpu`         | boolean         | `false`  | Pass the host GPU through to the sandbox               |
| `usb`         | list of strings | None     | USB device selectors to pass through to the sandbox   |
| `writableEnvFiles` | boolean     | `false`  | Let the sandbox write to shared environment files; local only |
@y
| Field         | Type            | Default  | Description                                           |
| ------------- | --------------- | -------- | ----------------------------------------------------- |
| `template`    | string          | None     | Custom sandbox template image                         |
| `memory`      | string          | None     | Memory limit, such as `8g` or `512m`                   |
| `cpus`        | integer         | `0`      | Number of CPUs. `0` selects the host default            |
| `pullPolicy`  | string          | `always` | Image pull policy: `always`, `missing`, or `never`     |
| `profile`     | string          | None     | Governance profile name                               |
| `skills`      | string          | Daemon default | Shared agent skills store access: `off`, `readonly`, or `readwrite` |
| `display`     | boolean         | `false`  | Provision a display socket for graphical applications |
| `fuse`        | boolean         | `sandbox.fuse` setting | Mount FUSE filesystems; local only |
| `gpu`         | boolean         | `false`  | Pass the host GPU through to the sandbox               |
| `usb`         | list of strings | None     | USB device selectors to pass through to the sandbox   |
| `writableEnvFiles` | boolean     | `false`  | Let the sandbox write to shared environment files; local only |
@z

@x
For local sandboxes, `cpus: 0` allocates all host CPUs, except on Linux arm64
hosts, where the default is capped at 16. Set `cpus` to an explicit count to
request a larger allocation, up to the number of available host CPUs. When creating a sandbox directly with
`sbx create` or `sbx run`, use `--cpus` for the same override.
@y
For local sandboxes, `cpus: 0` allocates all host CPUs, except on Linux arm64
hosts, where the default is capped at 16. Set `cpus` to an explicit count to
request a larger allocation, up to the number of available host CPUs. When creating a sandbox directly with
`sbx create` or `sbx run`, use `--cpus` for the same override.
@z

@x
`skills` controls access to the shared [agent skills](../workflows/agent-skills.md)
store. Set it to `off` to omit the mount, `readonly` to mount the store read-only,
or `readwrite` to let the sandbox modify shared skills. If omitted, it uses the
daemon's default, which is `readonly` unless your organization overrides it.
@y
`skills` controls access to the shared [agent skills](../workflows/agent-skills.md)
store. Set it to `off` to omit the mount, `readonly` to mount the store read-only,
or `readwrite` to let the sandbox modify shared skills. If omitted, it uses the
daemon's default, which is `readonly` unless your organization overrides it.
@z

@x
Set `fuse` to `false` to disable FUSE access for this sandbox. See the
[`sandbox.fuse` setting](settings.md#sandboxfuse) for defaults and when changes
take effect.
@y
Set `fuse` to `false` to disable FUSE access for this sandbox. See the
[`sandbox.fuse` setting](settings.md#sandboxfuse) for defaults and when changes
take effect.
@z

@x
### `lifecycle`
@y
### `lifecycle`
@z

@x
The `lifecycle` block declares commands that run on the host with your user
privileges. Use lifecycle commands for work that must happen outside the
sandbox, such as creating a workspace, seeding fixtures, or archiving state.
@y
The `lifecycle` block declares commands that run on the host with your user
privileges. Use lifecycle commands for work that must happen outside the
sandbox, such as creating a workspace, seeding fixtures, or archiving state.
@z

@x
```yaml
lifecycle:
  initialize:
    - name: Prepare workspace
      command: test -d web-app || git clone https://github.com/example/web-app
      timeout: 5m
  postCreate:
    - command: ./scripts/seed-fixtures.sh
      workdir: web-app
  preRemove:
    - command: ./scripts/archive-state.sh
```
@y
```yaml
lifecycle:
  initialize:
    - name: Prepare workspace
      command: test -d web-app || git clone https://github.com/example/web-app
      timeout: 5m
  postCreate:
    - command: ./scripts/seed-fixtures.sh
      workdir: web-app
  preRemove:
    - command: ./scripts/archive-state.sh
```
@z

@x
Lifecycle phases run at the following points:
@y
Lifecycle phases run at the following points:
@z

@x
| Phase        | Timing                                                                                                           |
| ------------ | ---------------------------------------------------------------------------------------------------------------- |
| `initialize` | Before other create or run actions. Runs for every `create` and `run`                                             |
| `postCreate` | After a new sandbox is created. For `run`, before attachment. Does not run when attaching to an existing sandbox   |
| `preRemove`  | After you approve removal and before `sbx` deletes resources. A failure produces a warning and removal continues  |
@y
| Phase        | Timing                                                                                                           |
| ------------ | ---------------------------------------------------------------------------------------------------------------- |
| `initialize` | Before other create or run actions. Runs for every `create` and `run`                                             |
| `postCreate` | After a new sandbox is created. For `run`, before attachment. Does not run when attaching to an existing sandbox   |
| `preRemove`  | After you approve removal and before `sbx` deletes resources. A failure produces a warning and removal continues  |
@z

@x
For lifecycle behavior with `sbx env exec`, see
[Create an environment sandbox](#create-an-environment-sandbox).
@y
For lifecycle behavior with `sbx env exec`, see
[Create an environment sandbox](#create-an-environment-sandbox).
@z

@x
Commands within a phase run in order and stop at the first failure. Make
`initialize` commands safe to run more than once.
@y
Commands within a phase run in order and stop at the first failure. Make
`initialize` commands safe to run more than once.
@z

@x
After `preRemove` commands finish, `sbx` generates the destroy plan again.
Removal stops if the commands introduced changes that weren't included in the
approved plan.
@y
After `preRemove` commands finish, `sbx` generates the destroy plan again.
Removal stops if the commands introduced changes that weren't included in the
approved plan.
@z

@x
Each command requires `command` and accepts the following fields:
@y
Each command requires `command` and accepts the following fields:
@z

@x
| Field     | Type   | Default           | Description                                                                    |
| --------- | ------ | ----------------- | ------------------------------------------------------------------------------ |
| `name`    | string | Command text      | Label shown in progress and plan output                                        |
| `command` | string | None              | Command passed to the user's shell                                             |
| `workdir` | string | Project directory | Host working directory. Relative paths resolve from the first file's directory |
| `timeout` | string | None              | Maximum runtime, such as `90s` or `5m`                                         |
@y
| Field     | Type   | Default           | Description                                                                    |
| --------- | ------ | ----------------- | ------------------------------------------------------------------------------ |
| `name`    | string | Command text      | Label shown in progress and plan output                                        |
| `command` | string | None              | Command passed to the user's shell                                             |
| `workdir` | string | Project directory | Host working directory. Relative paths resolve from the first file's directory |
| `timeout` | string | None              | Maximum runtime, such as `90s` or `5m`                                         |
@z

@x
Commands inherit the environment of the `sbx` process and receive the following
variables:
@y
Commands inherit the environment of the `sbx` process and receive the following
variables:
@z

@x
| Variable | Value |
| -------- | ----- |
| `SBX_LIFECYCLE_PHASE` | Phase running the command: `initialize`, `postCreate`, or `preRemove` |
| `SBX_ENV_FILE` | Absolute path to the last environment file in merge order |
| `SBX_ENV_FILES` | Absolute paths to all environment files in merge order, separated by `:` on macOS and Linux or `;` on Windows |
| `SBX_ENV_DIR` | [Project directory](#project-directory), used as the default host working directory |
| `SBX_SANDBOX_NAME` | Resolved sandbox name, including any `--name` override |
| `SBX_AGENT` | Resolved agent name |
| `SBX_WORKSPACE` | Primary workspace path on the host. Empty when no workspace is declared, including cloud environments |
@y
| Variable | Value |
| -------- | ----- |
| `SBX_LIFECYCLE_PHASE` | Phase running the command: `initialize`, `postCreate`, or `preRemove` |
| `SBX_ENV_FILE` | Absolute path to the last environment file in merge order |
| `SBX_ENV_FILES` | Absolute paths to all environment files in merge order, separated by `:` on macOS and Linux or `;` on Windows |
| `SBX_ENV_DIR` | [Project directory](#project-directory), used as the default host working directory |
| `SBX_SANDBOX_NAME` | Resolved sandbox name, including any `--name` override |
| `SBX_AGENT` | Resolved agent name |
| `SBX_WORKSPACE` | Primary workspace path on the host. Empty when no workspace is declared, including cloud environments |
@z

@x
For cloud environments, `sbx` commands run by lifecycle commands inherit cloud
mode and the selected endpoint. For example, `sbx cp` in a lifecycle command
targets the cloud even without `--cloud`. Cloud expiration does not invoke
`preRemove`. Save any work you need before the sandbox expires.
@y
For cloud environments, `sbx` commands run by lifecycle commands inherit cloud
mode and the selected endpoint. For example, `sbx cp` in a lifecycle command
targets the cloud even without `--cloud`. Cloud expiration does not invoke
`preRemove`. Save any work you need before the sandbox expires.
@z

@x
The environment file's `env` values and resolved secrets aren't passed to host
commands.
@y
The environment file's `env` values and resolved secrets aren't passed to host
commands.
@z

@x
### `secrets`
@y
### `secrets`
@z

@x
`secrets` maps service names to secret sources. Each entry must set exactly one
of `value`, `ref`, or `command`. The secret is stored at the sandbox scope when
the environment is created.
@y
`secrets` maps service names to secret sources. Each entry must set exactly one
of `value`, `ref`, or `command`. The secret is stored at the sandbox scope when
the environment is created.
@z

@x
| Field      | Type    | Default | Description                                                                  |
| ---------- | ------- | ------- | ---------------------------------------------------------------------------- |
| `value`    | string  | None    | Literal secret value                                                         |
| `ref`      | string  | None    | Vault URI, such as `op://Vault/Item/field`                                    |
| `command`  | string  | None    | Host shell command whose standard output becomes the secret                   |
| `snapshot` | boolean | `false` | Resolve `ref` or `command` once on the host and store the result as a literal |
| `refresh`  | string  | None    | Resolution policy for `ref` or `command`, such as `on-demand` or `55m`        |
| `backend`  | string  | Automatic | Resolver for `ref`: `sdk` or `cli`                                          |
| `noVerify` | boolean | `false` | Skip verifying that a `ref` or `command` resolves during provisioning          |
@y
| Field      | Type    | Default | Description                                                                  |
| ---------- | ------- | ------- | ---------------------------------------------------------------------------- |
| `value`    | string  | None    | Literal secret value                                                         |
| `ref`      | string  | None    | Vault URI, such as `op://Vault/Item/field`                                    |
| `command`  | string  | None    | Host shell command whose standard output becomes the secret                   |
| `snapshot` | boolean | `false` | Resolve `ref` or `command` once on the host and store the result as a literal |
| `refresh`  | string  | None    | Resolution policy for `ref` or `command`, such as `on-demand` or `55m`        |
| `backend`  | string  | Automatic | Resolver for `ref`: `sdk` or `cli`                                          |
| `noVerify` | boolean | `false` | Skip verifying that a `ref` or `command` resolves during provisioning          |
@z

@x
> [!WARNING]
> A literal `value` is visible to anyone with read access to the file. Use a
> vault URI with `ref` or obtain the value at runtime with `command`.
@y
> [!WARNING]
> A literal `value` is visible to anyone with read access to the file. Use a
> vault URI with `ref` or obtain the value at runtime with `command`.
@z

@x
```yaml
secrets:
  anthropic:
    ref: op://Private/Anthropic/api-key
    refresh: 55m
  github:
    command: gh auth token
```
@y
```yaml
secrets:
  anthropic:
    ref: op://Private/Anthropic/api-key
    refresh: 55m
  github:
    command: gh auth token
```
@z

@x
Secret commands execute from a fresh temporary directory on the host. Relative
helper paths resolve from that directory. Keep helpers and their dependencies
outside writable sandbox mounts. Use an absolute path, an absolute host
`PATH` entry, or an explicit change to the helper's private directory. See
[dynamic secret sources](/manuals/sandboxes-cli/configuration/credentials/secret-sources.md#use-a-dynamic-secret-source).
@y
Secret commands execute from a fresh temporary directory on the host. Relative
helper paths resolve from that directory. Keep helpers and their dependencies
outside writable sandbox mounts. Use an absolute path, an absolute host
`PATH` entry, or an explicit change to the helper's private directory. See
[dynamic secret sources](/manuals/sandboxes-cli/configuration/credentials/secret-sources.md#use-a-dynamic-secret-source).
@z

@x
Built-in 1Password and AWS Secrets Manager references also run from a temporary
directory and require provider tools in absolute host `PATH` directories. See
[dynamic secret sources](/manuals/sandboxes-cli/configuration/credentials/secret-sources.md#use-a-dynamic-secret-source) for provider
configuration requirements.
@y
Built-in 1Password and AWS Secrets Manager references also run from a temporary
directory and require provider tools in absolute host `PATH` directories. See
[dynamic secret sources](/manuals/sandboxes-cli/configuration/credentials/secret-sources.md#use-a-dynamic-secret-source) for provider
configuration requirements.
@z

@x
A cloud environment selects credentials from the cloud secret store at
creation. For a given service, a sandbox-scoped secret takes precedence over
the account default, and an entry in the environment file takes precedence
over both. The `secrets` field accepts [built-in services](credentials/_index.md#built-in-services)
supported in the cloud. To use `ref` or `command` there, set `snapshot: true`:
@y
A cloud environment selects credentials from the cloud secret store at
creation. For a given service, a sandbox-scoped secret takes precedence over
the account default, and an entry in the environment file takes precedence
over both. The `secrets` field accepts [built-in services](credentials/_index.md#built-in-services)
supported in the cloud. To use `ref` or `command` there, set `snapshot: true`:
@z

@x
```yaml
secrets:
  github:
    command: gh auth token
    snapshot: true
```
@y
```yaml
secrets:
  github:
    command: gh auth token
    snapshot: true
```
@z

@x
The command runs on the host after plan approval. The resolved value is stored
as a literal secret and doesn't refresh. Recreate the environment to rotate
it. Snapshots also work with local environments. A snapshot can't set
`refresh` or `noVerify`. Cloud snapshots use CLI resolvers for vault references
and don't support `backend: sdk`.
@y
The command runs on the host after plan approval. The resolved value is stored
as a literal secret and doesn't refresh. Recreate the environment to rotate
it. Snapshots also work with local environments. A snapshot can't set
`refresh` or `noVerify`. Cloud snapshots use CLI resolvers for vault references
and don't support `backend: sdk`.
@z

@x
### `bindings`
@y
### `bindings`
@z

@x
`bindings` approves credential injection domains for each service. The
environment merges these approvals into the user's global
`credentials.yaml`. Each service can contain an `apiKey` block, an `oauth`
block, or both. Each block contains a `domains` list:
@y
`bindings` approves credential injection domains for each service. The
environment merges these approvals into the user's global
`credentials.yaml`. Each service can contain an `apiKey` block, an `oauth`
block, or both. Each block contains a `domains` list:
@z

@x
```yaml
bindings:
  github:
    apiKey:
      domains:
        - api.github.com
```
@y
```yaml
bindings:
  github:
    apiKey:
      domains:
        - api.github.com
```
@z

@x
For a cloud environment, the CLI also checks that the cloud service supports
the kit's credential bindings and that the required injection domains have
been approved.
@y
For a cloud environment, the CLI also checks that the cloud service supports
the kit's credential bindings and that the required injection domains have
been approved.
@z

@x
`sbx env rm` preserves global bindings by default. Pass `--prune-bindings` to
remove every service binding declared by the environment file.
@y
`sbx env rm` preserves global bindings by default. Pass `--prune-bindings` to
remove every service binding declared by the environment file.
@z

@x
> [!WARNING]
> `--prune-bindings` deletes the complete global binding entry for every
> service declared in the environment file. This can affect other sandboxes
> that share those service bindings.
@y
> [!WARNING]
> `--prune-bindings` deletes the complete global binding entry for every
> service declared in the environment file. This can affect other sandboxes
> that share those service bindings.
@z

@x
### `registries`
@y
### `registries`
@z

@x
`registries` maps registry hostnames to pull credentials. Each entry requires
`secret` and accepts an optional `username`. Both fields accept a secret source
with exactly one of `value`, `ref`, or `command`.
@y
`registries` maps registry hostnames to pull credentials. Each entry requires
`secret` and accepts an optional `username`. Both fields accept a secret source
with exactly one of `value`, `ref`, or `command`.
@z

@x
When `username` is omitted, `sbx` stores a token-only credential. Registries
such as GHCR and GitLab accept token-only credentials.
@y
When `username` is omitted, `sbx` stores a token-only credential. Registries
such as GHCR and GitLab accept token-only credentials.
@z

@x
```yaml
registries:
  ghcr.io:
    secret:
      command: gh auth token
```
@y
```yaml
registries:
  ghcr.io:
    secret:
      command: gh auth token
```
@z

@x
### `mcp`
@y
### `mcp`
@z

@x
The `mcp.servers` list registers servers with the built-in
[MCP gateway](../mcp-gateway.md) and adds them to the sandbox. Remote servers
registered with `url` remain host-global and survive `sbx env rm`. In local
environments, servers registered with `command` belong to the environment
and can run only for its sandbox.
@y
The `mcp.servers` list registers servers with the built-in
[MCP gateway](../mcp-gateway.md) and adds them to the sandbox. Remote servers
registered with `url` remain host-global and survive `sbx env rm`. In local
environments, servers registered with `command` belong to the environment
and can run only for its sandbox.
@z

@x
| Field     | Type            | Required | Default | Description                                                     |
| --------- | --------------- | -------- | ------- | --------------------------------------------------------------- |
| `name`    | string          | Yes      | None    | Server name                                                     |
| `url`     | string          | No       | None    | Remote server URL, registry reference, or OCI reference          |
| `command` | string          | No       | None    | Command for a local stdio server                                 |
| `args`    | list of strings | No       | None    | Arguments passed to `command`                                   |
@y
| Field     | Type            | Required | Default | Description                                                     |
| --------- | --------------- | -------- | ------- | --------------------------------------------------------------- |
| `name`    | string          | Yes      | None    | Server name                                                     |
| `url`     | string          | No       | None    | Remote server URL, registry reference, or OCI reference          |
| `command` | string          | No       | None    | Command for a local stdio server                                 |
| `args`    | list of strings | No       | None    | Arguments passed to `command`                                   |
@z

@x
Each server must set exactly one of `url` or `command`.
@y
Each server must set exactly one of `url` or `command`.
@z

@x
To reuse servers already registered on the host, see
[Load registered servers when creating an environment](../mcp-gateway.md#load-registered-servers-when-creating-an-environment)
for a `postCreate` lifecycle example.
@y
To reuse servers already registered on the host, see
[Load registered servers when creating an environment](../mcp-gateway.md#load-registered-servers-when-creating-an-environment)
for a `postCreate` lifecycle example.
@z

@x
#### Approve local MCP commands
@y
#### Approve local MCP commands
@z

@x
A `command` server runs on your host with your privileges whenever the
sandbox's MCP gateway starts, including after restarts. The environment plan
shows the resolved executable and arguments before registration. Approval
pins the executable path, not the contents of executables, scripts, or
packages they load. Keep these files outside writable sandbox mounts.
@y
A `command` server runs on your host with your privileges whenever the
sandbox's MCP gateway starts, including after restarts. The environment plan
shows the resolved executable and arguments before registration. Approval
pins the executable path, not the contents of executables, scripts, or
packages they load. Keep these files outside writable sandbox mounts.
@z

@x
If an `initialize` command creates the executable or changes its resolved
path, `sbx` asks you to approve the resolved MCP command after initialization.
Declining that approval leaves the completed initialization work in place
but does not register the command. `--force` approves both stages for that
invocation.
@y
If an `initialize` command creates the executable or changes its resolved
path, `sbx` asks you to approve the resolved MCP command after initialization.
Declining that approval leaves the completed initialization work in place
but does not register the command. `--force` approves both stages for that
invocation.
@z

@x
Removing a command from the file and applying the environment revokes its
registration. `sbx env rm` removes the environment's command registrations.
@y
Removing a command from the file and applying the environment revokes its
registration. `sbx env rm` removes the environment's command registrations.
@z

@x
#### Recover a conflicting MCP registration
@y
#### Recover a conflicting MCP registration
@z

@x
An environment cannot take over a command registered manually or by another
environment, even when its executable and arguments match. Choose a different
server name, or remove the conflicting registration before applying the file.
@y
An environment cannot take over a command registered manually or by another
environment, even when its executable and arguments match. Choose a different
server name, or remove the conflicting registration before applying the file.
@z

@x
For a legacy or damaged registration, stop the daemon before removing only
its saved registration:
@y
For a legacy or damaged registration, stop the daemon before removing only
its saved registration:
@z

@x
```console
$ sbx daemon stop
$ sbx mcp rm --registration-only -- <SERVER_NAME>
```
@y
```console
$ sbx daemon stop
$ sbx mcp rm --registration-only -- <SERVER_NAME>
```
@z

@x
When the name is shared by multiple sandbox-owned registrations, select the
owning sandbox with `--sandbox`:
@y
When the name is shared by multiple sandbox-owned registrations, select the
owning sandbox with `--sandbox`:
@z

@x
```console
$ sbx daemon stop
$ sbx mcp rm --registration-only --sandbox <SANDBOX_NAME> -- <SERVER_NAME>
```
@y
```console
$ sbx daemon stop
$ sbx mcp rm --registration-only --sandbox <SANDBOX_NAME> -- <SERVER_NAME>
```
@z

@x
This removes only the selected sandbox's registration, including a damaged
sandbox-scoped record, and preserves other owners' registrations. Sandbox
selection requires valid, readable ownership metadata for an unscoped record;
`--sandbox` cannot recover a damaged unscoped record.
@y
This removes only the selected sandbox's registration, including a damaged
sandbox-scoped record, and preserves other owners' registrations. Sandbox
selection requires valid, readable ownership metadata for an unscoped record;
`--sandbox` cannot recover a damaged unscoped record.
@z

@x
Stopping the daemon interrupts its sandbox gateways. Registration-only removal
does not delete saved credentials or stop MCP processes that are already
running. Apply the environment again to register and approve the command for
its sandbox.
@y
Stopping the daemon interrupts its sandbox gateways. Registration-only removal
does not delete saved credentials or stop MCP processes that are already
running. Apply the environment again to register and approve the command for
its sandbox.
@z

@x
### `ports`
@y
### `ports`
@z

@x
`ports` publishes sandbox ports when the environment is created. Ports exposed
by a kit but omitted from this list receive an ephemeral host port.
@y
`ports` publishes sandbox ports when the environment is created. Ports exposed
by a kit but omitted from this list receive an ephemeral host port.
@z

@x
| Field      | Type    | Required | Default                              | Description                                     |
| ---------- | ------- | -------- | ------------------------------------ | ----------------------------------------------- |
| `sandbox`  | integer | Yes      | None                                 | Sandbox port from 1 through 65535               |
| `host`     | integer | No       | Ephemeral                            | Host port from 1 through 65535                  |
| `protocol` | string  | No       | `tcp4`, or `tcp6` for IPv6 `hostIP` | `tcp`, `tcp4`, `tcp6`, `udp`, `udp4`, or `udp6` |
| `hostIP`   | string  | No       | Loopback                             | Host interface to bind                          |
@y
| Field      | Type    | Required | Default                              | Description                                     |
| ---------- | ------- | -------- | ------------------------------------ | ----------------------------------------------- |
| `sandbox`  | integer | Yes      | None                                 | Sandbox port from 1 through 65535               |
| `host`     | integer | No       | Ephemeral                            | Host port from 1 through 65535                  |
| `protocol` | string  | No       | `tcp4`, or `tcp6` for IPv6 `hostIP` | `tcp`, `tcp4`, `tcp6`, `udp`, `udp4`, or `udp6` |
| `hostIP`   | string  | No       | Loopback                             | Host interface to bind                          |
@z

@x
Set `protocol: tcp` to bind both IPv4 and IPv6. Leave `hostIP` unset for a
dual-stack binding because an explicit address binds only its own IP family.
@y
Set `protocol: tcp` to bind both IPv4 and IPv6. Leave `hostIP` unset for a
dual-stack binding because an explicit address binds only its own IP family.
@z

@x
If a port can't be published, sandbox creation fails and removes the new
sandbox.
@y
If a port can't be published, sandbox creation fails and removes the new
sandbox.
@z
