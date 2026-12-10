%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

% __SUBDIR__ 対応

@x
title: Docker Sandboxes
description: Run AI coding agents in isolated environments
@y
title: Docker Sandbox
description: AI エージェントを隔離されたサンドボックス環境内で実行します。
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
    link: /ai/sandboxes/agents/
    icon: terminal
@y
  - title: "エージェント"
    description: "エージェントを選んでローカルサンドボックスとして設定します。"
    link: __SUBDIR__/ai/sandboxes/agents/
    icon: terminal
@z

@x
  - title: "Workflows"
    description: "Use Git, local development tools, authentication, and automation in sandboxes."
    link: /ai/sandboxes/workflows/
    icon: code
@y
  - title: "ワークフロー"
    description: "サンドボックス内にて Git、ローカル開発ツール、認証処理、オートメーションを利用します。"
    link: __SUBDIR__/ai/sandboxes/workflows/
    icon: code
@z

@x
  - title: "Configuration"
    description: "Manage credentials, project environments, GPU passthrough, and upstream proxies."
    link: /ai/sandboxes/configuration/
    icon: settings
@y
  - title: "設定"
    description: "認証情報、プロジェクト環境、GPU パススルー、上流のプロキシーを管理します。"
    link: __SUBDIR__/ai/sandboxes/configuration/
    icon: settings
@z

@x
  - title: "Integrations"
    description: "Connect editors and applications to a sandbox over SSH."
    link: /ai/sandboxes/integrations/
    icon: code
@y
  - title: "インテグレーション"
    description: "サンドボックス環境に向けて SSH 接続を行い、エディターやアプリケーションを利用します。"
    link: __SUBDIR__/ai/sandboxes/integrations/
    icon: code
@z

@x
  - title: "MCP gateway"
    description: "Register MCP servers and connect them to sandboxed agents."
    link: /ai/sandboxes/mcp-gateway/
    icon: box
@y
  - title: "MCP ゲートウェイ"
    description: "MCP サーバーを登録し、サンドボックス化したエージェントに接続します。"
    link: __SUBDIR__/ai/sandboxes/mcp-gateway/
    icon: box
@z

@x
  - title: "Kits"
    description: "Package tools and configuration into reusable sandbox environments."
    link: /ai/sandboxes/customize/
    icon: box
@y
  - title: "開発キット"
    description: "再利用可能なサンドボックス環境として、ツールや設定をパッケージ化します。"
    link: __SUBDIR__/ai/sandboxes/customize/
    icon: box
@z

@x
  - title: "Architecture"
    description: "Understand microVM isolation, workspace mounting, and networking."
    link: /ai/sandboxes/architecture/
    icon: book-open
@y
  - title: "アーキテクチャー"
    description: "microVM 分離技術、ワークスペースマウント、ネットワーク機能について理解します。"
    link: __SUBDIR__/ai/sandboxes/architecture/
    icon: book-open
@z

@x
  - title: "Security"
    description: "Review isolation, credential handling, and network policies."
    link: /ai/sandboxes/security/
    icon: settings
@y
  - title: "セキュリティ"
    description: "分離処理、認証情報、ネットワークポリシーを確認します。"
    link: __SUBDIR__/ai/sandboxes/security/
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
    link: /ai/sandboxes/troubleshooting/
    icon: search
@y
  - title: "トラブルシューティング"
    description: "全般的な問題を診断し、修正策を探します。"
    link: __SUBDIR__/ai/sandboxes/troubleshooting/
    icon: search
@z

@x
  - title: "FAQ"
    description: "Find answers about login requirements, telemetry, and other sandbox behavior."
    link: /ai/sandboxes/faq/
    icon: book-open
@y
  - title: "FAQ"
    description: "ログイン要件、テレメトリ (telemetry) といったサンドボックス環境の各種動作について調べます。"
    link: __SUBDIR__/ai/sandboxes/faq/
    icon: book-open
@z

@x
Docker Sandboxes run AI coding agents in isolated environments on your machine
or on Docker-managed cloud infrastructure. Use the `sbx` CLI to create and
manage either kind of sandbox.
@y
Docker Sandbox は AI コーディングエージェントを隔離した環境内において実行するものであり、ローカルマシン環境あるいは Docker 管理下のクラウドインフラストラクチャーを選ぶことができます。
`sbx` CLI を使って、いずれのサンドボックス環境でも、これを生成し管理していきます。
@z

@x
The `sbx` CLI and local sandbox compute are free to use, including for commercial
work. Cloud compute uses a
[pay-as-you-go subscription](/manuals/agentic-platform/signup.md#billing).
Model-provider charges are separate.
@y
`sbx` CLI とローカルサンドボックス環境は、商用利用も含めて無償で利用できます。
クラウドサンドボックス環境は従量課金制での利用となります。
モデル提供者への支払いは別途発生します。
@z

@x
Organization admins can
[centrally manage sandbox network, filesystem, and MCP policies](../governance/organization/_index.md),
for local sandboxes across developer machines.
Available on a separate paid subscription.
@y
ローカルのサンドボックス環境を構成する開発マシンに対して、組織管理者は [サンドボックスネットワーク、ファイルシステム、MCP ポリシーの一元管理](../governance/organization/_index.md) を行うことができます。
この場合は別途サブスクリプションの購入により利用可能です。
@z

@x
## Get started
@y
## はじめよう {#get-started}
@z

@x
[Install the `sbx` CLI](install.md) and sign in, then choose where to run your
agent:
@y
[`sbx` CLI のインストール](install.md) を行ってからサインインします。
そしてエージェントを実行する環境を選びます。
@z

@x
| Environment | Use it for | Start here |
| --- | --- | --- |
| Local sandboxes | Work with files and supported hardware on your machine | [Get started locally](get-started.md) |
| Cloud sandboxes | Run on Docker-managed compute without local virtualization | [Get started in the cloud](cloud/_index.md#get-started) |
@y
| 環境 | 利用目的 | 始めるなら |
| --- | --- | --- |
| ローカルサンドボックス | ローカルマシン内のファイルやハードウェアを使って動作します。 | [ローカルではじめよう](get-started.md) |
| クラウドサンドボックス | Docker により管理された環境で動作し、ローカルの仮想化技術を必要としません。 | [クラウドではじめよう](cloud/_index.md#get-started) |
@z

@x
The two environments have separate credentials, network policies, and lifecycle
controls. See [Compare local and cloud sandboxes](cloud/local-vs-cloud.md)
before adapting a workflow.
@y
2 つの環境はそれぞれに、認証情報、ネットワークポリシー、ライフサイクル制御を実現します。
ワークフローの実現にあたっては、[ローカルとクラウドのサンドボックス比較](cloud/local-vs-cloud.md) を確認しておいてください。
@z

@x
To create and manage cloud sandboxes from your application, see
[Sandboxes API and SDK](../sandboxes-api/_index.md).
@y
アプリケーションからクラウドサンドボックスを生成し制御する方法については、[Sandbox API と SDK](../sandboxes-api/_index.md) を参照してください。
@z

@x
## Explore the docs
@y
## ドキュメント参照 {#explore-the-docs}
@z

@x
The following guides describe local sandbox workflows. For cloud workflows,
see [Cloud sandboxes](cloud/).
@y
以下のガイドはローカルサンドボックス環境のワークフローを説明しています。
クラウド環境のワークフローについては [クラウドサンドボックス](cloud/) を参照してください。
@z

@x
## Feedback
@y
## フィードバック {#feedback}
@z

@x
Your feedback shapes what gets built next. If you run into a bug, hit a
missing feature, or have a suggestion, open an issue at
[github.com/docker/sbx-releases/issues](https://github.com/docker/sbx-releases/issues).
@y
みなさんからのフィードバックを受けて、次に作り上げていくものを決めていきます。
バグや不具合のある機能を見つけたり、提案をお持ちであれば、[github.com/docker/sbx-releases/issues](https://github.com/docker/sbx-releases/issues) にイシューをあげてください。
@z
