%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

% __SUBDIR__ 対応

@x
title: Get started with local Docker Sandboxes
linkTitle: Get started locally
@y
title: ローカルで Docker Sandbox をはじめよう
linkTitle: ローカルではじめよう
@z

@x
description: Configure agent credentials and work through your first local Docker Sandboxes session.
keywords: sandbox, sbx, get started, credentials, clone mode, network policy
@y
description: エージェントの認証情報を設定し、ローカルで初めての Docker Sandbox セッションを動作させます。
keywords: sandbox, sbx, get started, credentials, clone mode, network policy
@z

@x
This walkthrough uses local sandboxes. For cloud credentials and a first cloud
session, see [Get started with cloud sandboxes](cloud/_index.md#get-started).
@y
このウォークスルーではローカルのサンドボックスを扱います。
クラウドの認証情報やクラウドセッションを始めるなら [クラウドサンドボックスをはじめよう](cloud/_index.md#get-started) を参照してください。
@z

@x
Docker Sandboxes run AI coding agents in isolated microVM sandboxes. Each
sandbox gets its own Docker daemon, filesystem, and network — the agent can
build containers, install packages, and modify files without accessing host
resources beyond those you share.
@y
Docker Sandbox は、隔離されたマイクロ VM サンドボックス内において AI コーディングエージェントを実行します。
各サンドボックスでは、それぞれに個別の Docker デーモン、ファイルシステム、ネットワークが割り当てられます。
そしてそのエージェントは、ホスト側のリソースについて共有設定されたもの以外は利用することなく、コンテナーのビルド、パッケージのインストール、ファイル修正を行っていきます。
@z

@x
This page walks through your first session: run an agent in a sandbox, see how
the sandbox isolates it, control what it can reach on the network, and clean
up.
@y
本ページでは、初めてのセッションを実現していきます。
具体的にはサンボボックス内でエージェントを実行します。
エージェントがいかにしてサンドボックス内で隔離されているのか、ネットワーク処理をどのように制御しているのか、クリーンアップをどのように行うのかを見ていきます。
@z

@x
## Prerequisites
@y
## 前提条件 {#prerequisites}
@z

@x
- [Install the `sbx` CLI](install.md) and sign in to Docker
- Configure an authentication method for the agent you want to use. Most agents
  require an API key for their model provider. See the [agent pages](agents/)
  for provider-specific instructions.
@y
- [`sbx` CLI のインストール](install.md) を行い Docker にサインインしていること。
- 利用するエージェントに対して認証メソッドを設定していること。
  エージェントはたいてい、モデルプロバイダーに対する API キーを必要とします。
  プロバイダー固有の設定手順については [エージェントページ](agents/) を参照してください。
@z

@x
## Authenticate your agent
@y
## エージェントの認証 {#asuthenticate-your-agent}
@z

@x
For Claude Code with a Claude subscription (Max, Team, or Enterprise), no
upfront setup is needed — use the `/login` command inside the sandbox to sign
in with OAuth. The session token stays on your host and is never stored inside
the sandbox.
@y
Claude サブスクリプション (Max、Team、Enterprise) により Claude Code を利用している場合、事前のセットアップは不要です。
サンドボックス内において `/login` コマンドを使って OAuth によるサインインを行うだけです。
セッショントークンはホスト上に記録され、サンドボックス内に保存されることはありません。
@z

@x
If you prefer to authenticate with an API key, see
[Credentials](configuration/credentials.md) for how to store one with
`sbx secret set`.
@y
API キーを使って認証を行いたい場合は、[認証情報](configuration/credentials.md) を確認し、`sbx secret set` コマンドによる保存を行ってください。
@z

@x
To give the agent access to GitHub for creating pull requests or interacting
with repositories:
@y
エージェントから GitHub に対してプルリクエストを生成したり、リポジトリとの対話処理を行ったりするには、以下を実行します。
@z

% snip command...

@x
## Run your first sandbox
@y
## 初めてのサンドボックス実行 {#run-your-first-sandbox}
@z

@x
Pick a project directory and launch an agent with
[`sbx run`](/reference/cli/sbx/run/):
@y
プロジェクトディレクトリに入り、[`sbx run`](__SUBDIR__/reference/cli/sbx/run/) を使ってエージェントを起動します。
@z

% snip command...

@x
In an interactive terminal, the CLI prompts you to choose a preset if the
global network policy hasn't been initialized. Select **Balanced** to permit traffic to common development
services while blocking other destinations unless you approve them. If a policy
is already configured, the CLI uses it without prompting.
@y
対話処理を行う端末画面にて、グローバルなネットワークポリシーの設定がまだ行われていない場合、CLI はそのプリセットを選択するよう求めてきます。
**Balanced** を選ぶと、一般的な開発サービスへのトラフィックは許可され、それ以外の宛先へのトラフィックは、明示的に承認しない限りブロックされるようになります。
ポリシーが既に設定されていれば、プロンプトはなくなり、そのポリシーが利用されます。
@z

@x
To initialize the policy without an interactive prompt, run
`sbx policy init balanced` before `sbx run`. See
[Start from a preset](../governance/local/_index.md#start-from-a-preset) for the
available presets and how to change an existing policy.
@y
対話処理によらずにポリシーを初期化したい場合は、`sbx run` の実行の前に `sbx policy init balanced` を実行します。
利用可能なプリセットや既存ポリシーの変更方法については [プリセットからはじめる](../governance/local/_index.md#start-from-a-preset) を参照してください。
@z

@x
Replace `claude` with the agent you want to use — see [Agents](agents/) for the
full list.
@y
`claude` の部分は、利用したいエージェントに合わせて書き換えてください。
エージェントの一覧は [エージェント](agents/) を参照してください。
@z

@x
The first run takes a little longer while the agent image is pulled. Subsequent
runs reuse the cached image and start in seconds.
@y
初めての実行の際には多少の時間を要します。
それはエージェントイメージがプルされるからです。
二度め以降の実行ではキャッシュされたイメージが再利用されるため、起動は即座に行われます。
@z

@x
This attaches you to the agent running inside the sandbox. Give it a real
task — ask it to add a feature, install a dependency, or build and run your
project. The agent has a full Linux environment with its own Docker daemon, so
it can install packages, build images, and start containers on its own while it
works.
@y
上の処理を通じて、サンドボックス内でエージェントが起動します。
そこで具体的なタスクを指示してみましょう。
機能を追加する、依存パッケージをインストールする、プロジェクトのビルドと実行を行う、といった具合です。
エージェントは、独自の Docker デーモンを備えた完全な Linux 環境を有しています。
したがってパッケージのインストール、イメージのビルド、コンテナーの起動といったことを、独自に動作しながら行うことができます。
@z

@x
## See what the agent can touch
@y
## エージェントが扱える内容を確認 {#see-what-the-agent-can-touch}
@z

@x
From another terminal, list your sandboxes:
@y
別端末を使ってサンドボックスの一覧を表示させます。
@z

% snip command...

@x
Each row shows a sandbox's name, agent, status,
[published ports](usage.md#publish-ports), workspace, and age. The workspace is
the host directory shared into the sandbox and the one part of your machine
the agent can see.
@y
出力の 1 行には、サンドボックスの名前、エージェント、ステータス、[公開ポート](usage.md#publish-ports)、ワークスペース、生成時間が表示されます。
ワークスペースとは、サンドボックス内に共有されたホストディレクトリのことであり、ローカルマシン上においてエージェントが参照可能な場所を表します。
@z

@x
When you run `sbx run` from a project directory without passing a workspace
path, the current directory is mounted read-write. The agent and your host see
the same files. Edits the agent makes to your project appear in your working
tree as it writes them, and you review them as an ordinary Git diff before
committing.
@y
プロジェクトディレクトリにおいて `sbx run` を実行した際に、ワークスペースのパスを受け渡さなかった場合は、カレントディレクトリが読み書き可能な状態でマウントされます。
エージェントとホストの両方が、そこにあるファイルを取り扱えるようになります。
エージェントがプロジェクト内において行った編集処理は、書き込まれたら即座にワーキングツリーに反映されます。
その内容は、ちょうどコミット前の Git diff と同じように確認することができます。
@z

@x
Everything else runs inside the microVM, isolated from your host:
@y
マイクロ VM 内で実行されているものを除けば、それ以外はホストから隔離されています。
@z

@x
- The agent has its own filesystem, Docker daemon, and network.
- Packages it installs, images it pulls, and containers it starts stay inside
  the sandbox. Your host system is untouched, and removing the sandbox discards
  them.
@y
- エージェントには、独自のファイルシステム、Docker デーモン、ネットワークがあります。
- インストールするパッケージ、プルするイメージ、起動するコンテナーはすべてサンドボックス内にあります。
  ホストシステムが変更されることはなく、サンドボックスが削除されればそれらもなくなります。
@z

@x
If you'd rather the agent not touch your working tree at all — for example,
when running several agents on one repository — use
[clone mode](usage.md#clone-mode), which gives it a private clone instead.
@y
たとえば 1 つのリポジトリに対して複数のエージェントを動作させるといった場合で、ワーキングツリーに一切触れさせないようにしたい場合は [クローンモード](usage.md#clone-mode) を使う方法があります。
これを用いると、プライベートなクローンが割り当てられることになります。
@z

@x
## Control what the agent can reach
@y
## エージェントが扱える内容を管理 {#control-what-the-agent-can-reach}
@z

@x
Isolation isn't only about the filesystem. You also control what the sandbox
can reach on the network. You can inspect or adjust the active policy at any
time.
@y
隔離されるものと言えばファイルシステムだけではありません。
サンドボックスがどのネットワークに接続できるかをコントロールすることもできます。
そしてアクティブなポリシーはどのタイミングでも確認し調整することができます。
@z

@x
Check which rules are in effect:
@y
どういったルールが有効になっているのかは、以下のようにして確認します。
@z

% snip command...

@x
To allow a specific host:
@y
特定のホストに許可を与えるには以下のようにします。
@z

% snip command...

@x
With Balanced, common development services are permitted by default. With
Locked Down, destinations need an allow rule from you or a kit. Built-in agent
kits can add rules for their model providers. See
[local policy](../governance/local/_index.md) for the full rule set
and how to customize it.
@y
Balanced を指定している場合、デフォルトで一般的な開発サービスが許可されます。
Locked Down を指定している場合は、あて先に対して明示的に、あるいは kit により許可ルールを指定する必要があります。
ビルトインのエージェントキットの場合は、対応するモデルプロバイダーに対するルールを指定できます。
ルールセット一覧およびそのカスタマイズ方法については [ローカルポリシー](../governance/local/_index.md) を参照してください。
@z

@x
## Clean up
@y
## クリーンアップ {#clean-up}
@z

@x
Sandboxes persist after the agent exits, so you can stop one and pick up where
you left off later:
@y
サンドボックスはエージェントを終了させても保持されています。
したがって一度中断させても、その中断状態から復帰して作業を再開することができます。
@z

% snip command...

@x
Installed packages, Docker images, and configuration changes are preserved
across restarts. When you're done with a sandbox, remove it to reclaim disk
space:
@y
パッケージインストール、Docker イメージ、設定変更といった内容は、再起動後も維持されます。
サンドボックスでの作業を終えたら、削除操作を行ってディスク容量を解放させます。
@z

% snip command...

@x
Removing a sandbox deletes everything inside it — installed packages, Docker
images, and the in-sandbox Git clone if you used clone mode. Files in your
host working tree are unaffected.
@y
サンドボックスを削除すると、その内部にあったすべてのもの (インストールパッケージ、Docker イメージ、クローンモード利用時にはその Git クローン) が削除されます。
ホスト側ワーキングツリー内のファイルに影響はありません。
@z

@x
## What's next
@y
## 次は何 {#whats-next}
@z

@x
You've run an agent, seen how the sandbox isolates it, and controlled its
network access. A few directions from here.
@y
ここまでに実施したことは、エージェントを起動し、サンドボックスがいかに隔離されているかを確認しました。
そしてネットワークアクセスを管理できることを確認しました。
ここから先には、さらにいろいろな作業があります。
@z

@x
Run `sbx` with no arguments to open the interactive dashboard: a live view of
every sandbox where you can attach to agents, open shells, and manage network
rules from one place.
@y
`sbx` コマンドを引数なしで実行すると、対話形式のダッシュボードが開きます。
これはサンドボックスのすべてをリアルタイムで確認できる画面であり、ここからエージェントへの接続、シェル起動、一元的なネットワークルールの管理を行うことができます。
@z

@x
![The interactive dashboard showing sandbox status, resource usage, and network governance controls.](images/sbx-dashboard.png)
@y
![対話型ダッシュボード、サンドボックスステータス、リソース使用量、ネットワーク管理](images/sbx-dashboard.png)
@z

@x
Then explore:
@y
ここから先は以下を確認してください。
@z

@x
- [Usage guide](usage.md) — basic commands, reconnecting, workspaces, and port
  publishing.
- [Workflow patterns](workflows/) — Git strategies, local services, CI, and
  authenticated tools.
- [Sandbox environment files](configuration/environment-files.md) — declare and share
  repeatable local sandbox configurations with `sbxenv.yaml`.
- [Customize with kits](customize/) — package an agent, its tools, and its
  network rules into a reusable definition you launch with a single flag.
- [Agents](agents/) — the full list of supported agents and how to configure
  each one.
- [Sandbox governance](../governance/) — centrally manage network, filesystem, and MCP
  policies across a team.
@y
- [利用ガイド](usage.md) — 基本コマンド、再接続、ワークスペース、ポート公開など。
- [ワークフローパターン](workflows/) — Git ストラテジー、ローカルサービス、CI、認証ツールなど。- [サンドボックス環境ファイル](configuration/environment-files.md) — `sbxenv.yaml` を使って再利用可能なローカルサンドボックス構成を定義し共有します。
- [kit を使ったカスタマイズ](customize/) — エージェントとツール、ネットワークルールを、ただ一つのフラグを使って再利用可能な定義へとパッケージ化します。
- [エージェント](agents/) — サポートされているエージェントの一覧とその設定方法について。
- [Sandbox governance](../governance/) — チーム全体にわたって、ネットワーク、ファイルシステム、MCP ポリシーを一元管理します。
@z
