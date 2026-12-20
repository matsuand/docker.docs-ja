%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

% __SUBDIR__ 対応

@x
title: Sandboxes CLI
description: Create and manage local and cloud sandboxes with the standalone sbx CLI. Docker Desktop isn't required.
@y
title: Sandboxes CLI
description: スタンドアローンの sbx CLI を使って、ローカルまたはクラウドのサンドボックスを生成して管理します。Docker Desktop は必要ありません。
@z

@x
keywords:
  - Docker Sandboxes
  - sbx CLI
  - AI coding agents
  - microVM
  - local sandboxes
  - cloud sandboxes
@y
keywords:
  - Docker Sandboxes
  - sbx CLI
  - AI coding agents
  - microVM
  - local sandboxes
  - cloud sandboxes
@z

@x
schema:
  type: CollectionPage
  about: sandboxes
  article: true
  itemList:
    source: grid
    name: Explore the docs
@y
schema:
  type: CollectionPage
  about: sandboxes
  article: true
  itemList:
    source: grid
    name: ドキュメント参照
@z

% grid:

@x
  - title: "Agents"
    description: "Choose an agent and configure it for local sandboxes."
    link: /sandboxes-cli/agents/
    icon: terminal
@y
  - title: "エージェント"
    description: "エージェントを選んでローカルサンドボックスとして設定します。"
    link: __SUBDIR__/sandboxes-cli/agents/
    icon: terminal
@z

@x
  - title: "Workflows"
    description: "Use Git, local development tools, authentication, and automation in sandboxes."
    link: /sandboxes-cli/workflows/
    icon: code
@y
  - title: "ワークフロー"
    description: "サンドボックス内にて Git、ローカル開発ツール、認証処理、オートメーションを利用します。"
    link: __SUBDIR__/sandboxes-cli/workflows/
    icon: code
@z

@x
  - title: "Configuration"
    description: "Manage credentials, project environments, GPU passthrough, and upstream proxies."
    link: /sandboxes-cli/configuration/
    icon: settings
@y
  - title: "設定"
    description: "認証情報、プロジェクト環境、GPU パススルー、上流のプロキシーを管理します。"
    link: __SUBDIR__/sandboxes-cli/configuration/
    icon: settings
@z

@x
  - title: "Integrations"
    description: "Connect editors and applications to a sandbox over SSH."
    link: /sandboxes-cli/integrations/
    icon: code
@y
  - title: "インテグレーション"
    description: "サンドボックス環境に向けて SSH 接続を行い、エディターやアプリケーションを利用します。"
    link: __SUBDIR__/sandboxes-cli/integrations/
    icon: code
@z

@x
  - title: "MCP tools"
    description: "Select MCP servers at launch or attach one to a running sandbox."
    link: /sandboxes-cli/mcp-gateway/
    icon: box
@y
  - title: "MCP ツール"
    description: "実行中サンドボックスとの起動、アタッチを行う MCP サーバーを選びます。"
    link: __SUBDIR__/sandboxes-cli/mcp-gateway/
    icon: box
@z

@x
  - title: "Kits"
    description: "Run a workload kit and add mixins with the CLI."
    link: /sandboxes-cli/use-kits/
    icon: box
@y
  - title: "Kit"
    description: "Run a workload kit and add mixins with the CLI."
    link: __SUBDIR__/sandboxes-cli/use-kits/
    icon: box
@z

@x
  - title: "Architecture"
    description: "Understand microVM isolation, workspace mounting, and networking."
    link: /sandboxes/architecture/
    icon: book-open
@y
  - title: "アーキテクチャー"
    description: "microVM 分離技術、ワークスペースマウント、ネットワーク機能について理解します。"
    link: __SUBDIR__/sandboxes/architecture/
    icon: book-open
@z

@x
  - title: "Security"
    description: "Review isolation, credential handling, and network policies."
    link: /sandboxes/security/
    icon: settings
@y
  - title: "セキュリティ"
    description: "分離処理、認証情報、ネットワークポリシーを確認します。"
    link: __SUBDIR__/sandboxes/security/
    icon: settings
@z

@x
  - title: "CLI reference"
    description: "Find commands and options for the `sbx` CLI."
    link: /reference/cli/sbx/
    icon: terminal
@y
  - title: "CLI リファレンス"
    description: "`sbx` CLI コマンドやオプションについて調べます。"
    link: __SUBDIR__/reference/cli/sbx/
    icon: terminal
@z

@x
  - title: "Troubleshooting"
    description: "Diagnose common issues and find fixes."
    link: /sandboxes-cli/troubleshooting/
    icon: search
@y
  - title: "トラブルシューティング"
    description: "全般的な問題を診断し、修正策を探します。"
    link: __SUBDIR__/sandboxes-cli/troubleshooting/
    icon: search
@z

@x
  - title: "FAQ"
    description: "Find answers about network requirements, telemetry, and local sandbox settings."
    link: /sandboxes-cli/faq/
    icon: book-open
@y
  - title: "FAQ"
    description: "ネットワーク要件、テレメトリ (telemetry) といったローカルサンドボックス環境の設定について調べます。"
    link: __SUBDIR__/sandboxes-cli/faq/
    icon: book-open
@z

@x
Use `sbx` to launch a coding agent on your computer or in a cloud sandbox.
The CLI and local sandbox compute are free to use, including for commercial
work. For cloud compute, [choose sbx flex or sbx +](/manuals/sandboxes-web/signup.md#choose-a-plan).
@y
Use `sbx` to launch a coding agent on your computer or in a cloud sandbox.
The CLI and local sandbox compute are free to use, including for commercial
work. For cloud compute, [choose sbx flex or sbx +](/manuals/sandboxes-web/signup.md#choose-a-plan).
@z

@x
For organizations with a governance subscription, administrators can
[manage network, filesystem, and MCP policies](../ai-governance/organization/_index.md)
for local sandboxes across developers' machines.
@y
For organizations with a governance subscription, administrators can
[manage network, filesystem, and MCP policies](../ai-governance/organization/_index.md)
for local sandboxes across developers' machines.
@z

@x
## Get started
@y
## はじめよう {#get-started}
@z

@x
[Install the CLI](install.md) and sign in. To launch a coding agent,
[choose a model source](start.md).
@y
[CLI のインストール](install.md) を行ってからサインインします。
コーディングエージェントを起動するには、[モデルソースの選定](start.md) を行います。
@z

@x
| Environment | Use it for | Start here |
| --- | --- | --- |
| Local sandboxes | Work with files and supported hardware on your machine | [Explore a local sandbox](get-started.md) |
| Cloud sandboxes | Run on Docker-managed compute without local virtualization | [Get started in the cloud](cloud/_index.md#get-started) |
@y
| 環境 | 利用目的 | 始めるなら |
| --- | --- | --- |
| ローカルサンドボックス | ローカルマシン内のファイルやハードウェアを使って動作します。 | [ローカルサンドボックスの確認](get-started.md) |
| クラウドサンドボックス | Docker により管理された環境で動作し、ローカルの仮想化技術を必要としません。 | [クラウドではじめよう](cloud/_index.md#get-started) |
@z

@x
The two environments have separate credentials, network policies, and lifecycle
controls. See [Compare local and cloud sandboxes](/manuals/sandboxes/local-and-cloud.md)
before adapting a workflow.
@y
2 つの環境はそれぞれに、認証情報、ネットワークポリシー、ライフサイクル制御を実現します。
ワークフローの実現にあたっては、[ローカルとクラウドのサンドボックス比較](/manuals/sandboxes/local-and-cloud.md) を確認しておいてください。
@z

@x
To create and manage local and cloud sandboxes from your application, see
[Sandboxes API and SDK](../sandboxes-api/_index.md).
@y
アプリケーションからローカルまたはクラウドのサンドボックスを生成し制御する方法については、[Sandbox API と SDK](../sandboxes-api/_index.md) を参照してください。
@z

@x
## Explore the docs
@y
## ドキュメント参照 {#explore-the-docs}
@z

@x
For cloud-specific commands and settings, see [Cloud sandboxes](cloud/).
@y
クラウド固有のコマンドや設定については [クラウドサンドボックス](cloud/) を参照してください。
@z

@x
## Feedback
@y
## フィードバック {#feedback}
@z

@x
To report a bug or request a feature, open an issue at
[github.com/docker/sbx-releases/issues](https://github.com/docker/sbx-releases/issues).
@y
バグや機能リクエストがあれば、[github.com/docker/sbx-releases/issues](https://github.com/docker/sbx-releases/issues) に issue を上げてください。
@z
