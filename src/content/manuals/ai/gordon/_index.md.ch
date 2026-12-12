%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Gordon
description:
  AI assistant for Docker workflows - execute tasks, debug issues, and
  manage containers with intelligent assistance
@y
title: Gordon
description:
  Docker ワークフロー向け AI アシスタント。
  インテリジェントなアシスタント機能を使ってタスク実行、デバッグ、コンテナー管理を行います。
@z

@x
keywords: gordon, ai assistant, docker ai, docker desktop
@y
keywords: gordon, ai assistant, docker ai, docker desktop
@z

@x
  - title: "Docker Desktop"
    description: "Use Gordon to work with containers from Docker Desktop."
    link: /ai/gordon/how-to/docker-desktop/
    icon: box
@y
  - title: "Docker Desktop"
    description: "Docker Desktop から Gordon を使ってコンテナーを操作します。"
    link: __SUBDIR__/ai/gordon/how-to/docker-desktop/
    icon: box
@z

@x
  - title: "CLI"
    description: "Use Gordon from your terminal with `docker ai`."
    link: /ai/gordon/how-to/cli/
    icon: terminal
@y
  - title: "CLI"
    description: "端末から `docker ai` により Gordon を利用します。"
    link: __SUBDIR__/ai/gordon/how-to/cli/
    icon: terminal
@z

@x
  - title: "Permissions"
    description: "Configure approvals for the actions Gordon takes."
    link: /ai/gordon/how-to/permissions/
    icon: settings
@y
  - title: "パーミッション"
    description: "Gordon が処理するアクションへの承認を設定します。"
    link: __SUBDIR__/ai/gordon/how-to/permissions/
    icon: settings
@z

@x
  - title: "Configure tools"
    description: "Configure the tools Gordon can use."
    link: /ai/gordon/how-to/configure-tools/
    icon: settings
@y
  - title: "設定ツール"
    description: "Gordon が利用するツールを設定します。"
    link: __SUBDIR__/ai/gordon/how-to/configure-tools/
    icon: settings
@z

@x
  - title: "Use cases"
    description: "Explore Docker tasks you can work on with Gordon."
    link: /ai/gordon/use-cases/
    icon: book-open
@y
  - title: "ユースケース"
    description: "Gordon を使って動作する Docker タスクを確認します。"
    link: __SUBDIR__/ai/gordon/use-cases/
    icon: book-open
@z

@x
  - title: "Usage limits"
    description: "Understand plan limits for Gordon."
    link: /ai/gordon/usage-limits/
    icon: search
@y
  - title: "利用上限"
    description: "Gordon に対する利用上限について理解します。"
    link: __SUBDIR__/ai/gordon/usage-limits/
    icon: search
@z

@x
{{< summary-bar feature_name="Gordon" >}}
@y
{{< summary-bar feature_name="Gordon" >}}
@z

@x
Gordon is an AI-powered assistant that takes action on your Docker workflows.
It analyzes your environment, proposes solutions, and executes commands with
your permission.
@y
Gordon is an AI-powered assistant that takes action on your Docker workflows.
It analyzes your environment, proposes solutions, and executes commands with
your permission.
@z

@x
## Explore the docs
@y
## ドキュメントの確認 {#explore-the-docs}
@z

@x
## What Gordon does
@y
## What Gordon does
@z

@x
Gordon takes action to help you with Docker tasks:
@y
Gordon takes action to help you with Docker tasks:
@z

@x
- Explains Docker concepts and commands
- Searches Docker documentation and web resources for solutions
- Writes and modifies Dockerfiles following best practices
- Debugs container failures by reading logs and proposing fixes
- Manages containers, images, volumes, and networks
@y
- Explains Docker concepts and commands
- Searches Docker documentation and web resources for solutions
- Writes and modifies Dockerfiles following best practices
- Debugs container failures by reading logs and proposing fixes
- Manages containers, images, volumes, and networks
@z

@x
Gordon proposes every action before executing. You approve what it does.
@y
Gordon proposes every action before executing. You approve what it does.
@z

@x
## Where to use Gordon
@y
## Where to use Gordon
@z

@x
Gordon is available on four surfaces:
@y
Gordon is available on four surfaces:
@z

@x
- Open the Gordon view from the Docker Desktop sidebar to run Docker commands
  with your approval. See [Using Gordon in Docker
  Desktop](./how-to/docker-desktop.md).
- Run `docker ai` in the terminal to use the full assistant from the command
  line. See [Using Gordon via CLI](./how-to/cli.md).
- Select the Gordon icon on any repository page at
  [hub.docker.com](https://hub.docker.com) to ask about a repository's
  images, tags, and metadata. Hand off to Docker Desktop to take action.
- Select the Gordon icon on any page at
  [docs.docker.com](https://docs.docker.com) to ask Docker questions.
@y
- Open the Gordon view from the Docker Desktop sidebar to run Docker commands
  with your approval. See [Using Gordon in Docker
  Desktop](./how-to/docker-desktop.md).
- Run `docker ai` in the terminal to use the full assistant from the command
  line. See [Using Gordon via CLI](./how-to/cli.md).
- Select the Gordon icon on any repository page at
  [hub.docker.com](https://hub.docker.com) to ask about a repository's
  images, tags, and metadata. Hand off to Docker Desktop to take action.
- Select the Gordon icon on any page at
  [docs.docker.com](https://docs.docker.com) to ask Docker questions.
@z

@x
Gordon is free to use with a usage quota. Docker Desktop and the CLI count
against your Docker account's [usage limits](./usage-limits.md). Gordon on
Docker Hub and docs.docker.com does not require a Docker account or a Docker
Desktop install. It has its own shared public usage limit and does not access
your Docker environment.
@y
Gordon is free to use with a usage quota. Docker Desktop and the CLI count
against your Docker account's [usage limits](./usage-limits.md). Gordon on
Docker Hub and docs.docker.com does not require a Docker account or a Docker
Desktop install. It has its own shared public usage limit and does not access
your Docker environment.
@z

@x
Settings Management controls for Gordon apply to Docker Desktop and the CLI.
They do not disable Gordon on Docker Hub or Docker Docs.
@y
Settings Management controls for Gordon apply to Docker Desktop and the CLI.
They do not disable Gordon on Docker Hub or Docker Docs.
@z

@x
## Get started
@y
## Get started
@z

@x
### Prerequisites
@y
### Prerequisites
@z

@x
Before you begin:
@y
Before you begin:
@z

@x
- Docker Desktop 4.74 or later
- Sign in to your Docker account
@y
- Docker Desktop 4.74 or later
- Sign in to your Docker account
@z

@x
> [!NOTE]
> Gordon is enabled by default for signed-in Docker Personal, Pro, and Team
> users. For accounts that belong to a Docker Business organization, Gordon in
> Docker Desktop and the CLI is disabled by default. Access requires two steps:
>
> 1. Contact Docker Support to activate Gordon for your organization. Docker
>    will confirm when activation is complete.
> 2. Once confirmed, an organization administrator must turn on Gordon via
>    [Settings Management](/manuals/desktop/enterprise/hardened-desktop/settings-management/_index.md).
>    Set **Enable Gordon** to **Enabled** or **Always enabled**. Ensure all
>    Settings Management prerequisites are met for the setting to take effect
>    on Docker Desktop clients.
@y
> [!NOTE]
> Gordon is enabled by default for signed-in Docker Personal, Pro, and Team
> users. For accounts that belong to a Docker Business organization, Gordon in
> Docker Desktop and the CLI is disabled by default. Access requires two steps:
>
> 1. Contact Docker Support to activate Gordon for your organization. Docker
>    will confirm when activation is complete.
> 2. Once confirmed, an organization administrator must turn on Gordon via
>    [Settings Management](/manuals/desktop/enterprise/hardened-desktop/settings-management/_index.md).
>    Set **Enable Gordon** to **Enabled** or **Always enabled**. Ensure all
>    Settings Management prerequisites are met for the setting to take effect
>    on Docker Desktop clients.
@z

@x
### Quick start
@y
### Quick start
@z

@x
{{< tabs >}}
{{< tab name="Docker Desktop" >}}
@y
{{< tabs >}}
{{< tab name="Docker Desktop" >}}
@z

@x
1. Open Docker Desktop.
2. Select **Gordon** in the sidebar.
3. Select your project directory.
4. Type a question: "What containers are running?"
@y
1. Open Docker Desktop.
2. Select **Gordon** in the sidebar.
3. Select your project directory.
4. Type a question: "What containers are running?"
@z

@x
   ![Gordon running in Docker Desktop](./images/gordon_gui.avif)
@y
   ![Gordon running in Docker Desktop](./images/gordon_gui.avif)
@z

@x
5. Review Gordon's proposed actions and approve.
@y
5. Review Gordon's proposed actions and approve.
@z

@x
{{< /tab >}}
{{< tab name="CLI" >}}
@y
{{< /tab >}}
{{< tab name="CLI" >}}
@z

@x
1. Open your terminal and run:
@y
1. Open your terminal and run:
@z

@x
   ```console
   $ docker ai
   ```
@y
   ```console
   $ docker ai
   ```
@z

@x
   This opens the Terminal User Interface (TUI) for Gordon.
@y
   This opens the Terminal User Interface (TUI) for Gordon.
@z

@x
2. Type a question: "what containers are running?" and press <kbd>Enter</kbd>.
@y
2. Type a question: "what containers are running?" and press <kbd>Enter</kbd>.
@z

@x
   ![Gordon running in the terminal](./images/gordon_tui.avif)
@y
   ![Gordon running in the terminal](./images/gordon_tui.avif)
@z

@x
3. Review Gordon's proposed actions and approve by typing `y`.
@y
3. Review Gordon's proposed actions and approve by typing `y`.
@z

@x
{{< /tab >}}
{{< /tabs >}}
@y
{{< /tab >}}
{{< /tabs >}}
@z

@x
### Permissions
@y
### Permissions
@z

@x
By default, Gordon asks for approval before executing actions. You can approve
individual actions or allow all actions for the current session.
@y
By default, Gordon asks for approval before executing actions. You can approve
individual actions or allow all actions for the current session.
@z

@x
![Gordon permission request](./images/gordon_permissions_prompt.avif)
@y
![Gordon permission request](./images/gordon_permissions_prompt.avif)
@z

@x
Permissions reset for each session. To configure default permissions or enable
auto-approve mode, see [Permissions](./how-to/permissions.md).
@y
Permissions reset for each session. To configure default permissions or enable
auto-approve mode, see [Permissions](./how-to/permissions.md).
@z

@x
### Try these examples
@y
### Try these examples
@z

@x
Container inspection:
@y
Container inspection:
@z

@x
```console
$ docker ai "show me logs from my nginx container"
```
@y
```console
$ docker ai "show me logs from my nginx container"
```
@z

@x
Dockerfile review:
@y
Dockerfile review:
@z

@x
```console
$ docker ai "review my Dockerfile for best practices"
```
@y
```console
$ docker ai "review my Dockerfile for best practices"
```
@z

@x
Image management:
@y
Image management:
@z

@x
```console
$ docker ai "list my local images and their sizes"
```
@y
```console
$ docker ai "list my local images and their sizes"
```
@z
