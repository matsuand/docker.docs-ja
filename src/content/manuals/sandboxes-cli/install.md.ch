%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Install Docker Sandboxes
linkTitle: Install
@y
title: Docker Sandbox のインストール
linkTitle: インストール
@z

@x
description: Install the sbx CLI on macOS, Windows, or Linux and sign in to Docker Sandboxes.
keywords: sandbox, sbx, install, macOS, Windows, Linux, Ubuntu
@y
description: macOS、Windows、Linux において sbx CLI をインストールし、Docker Sandbox にサインインします。
keywords: sandbox, sbx, install, macOS, Windows, Linux, Ubuntu
@z

@x
Install the `sbx` CLI to run AI coding agents in local or cloud sandboxes. You
don't need Docker Desktop or Docker Engine to use `sbx`. Cloud sandboxes require
version 0.45.0 or later for the workflows in these guides.
@y
`sbx` CLI をインストールして、ローカルサンドボックスあるいはクラウドサンドボックスにおいて AI コーディングエージェントを実行します。
`sbx` の利用にあたって Docker Desktop や Docker Engine は必要ありません。
クラウドサンドボックスに関して、本ガイドが示すワークフローはバージョン 0.45.0 またはそれ以降を必要とします。
@z

@x
## Prerequisites
@y
## 前提条件 {#prerequisites}
@z

@x
The operating system and processor requirements apply to the CLI installation.
Hypervisor and KVM setup is required only to run local sandboxes. For cloud
account requirements, see [Cloud sandboxes](cloud/_index.md#prerequisites).
@y
CLI インストールにあたっては、オペレーティングシステムおよびプロセッサーに対する要件があります。
ハイパーバイザーや KVM の設定は、ローカルサンドボックスの実行にあたってのみ必要です。
クラウドアカウント要件については [クラウドサンドボックス](cloud/_index.md#prerequisites) を参照してください。
@z

@x
### macOS
@y
### macOS
@z

@x
- macOS Sonoma version 14 or later
- Apple silicon
@y
- macOS Sonoma バージョン 14 またはそれ以降
- Apple silicon
@z

@x
### Windows
@y
### Windows
@z

@x
- Windows 11
- A 64-bit Intel or AMD processor
- Windows Hypervisor Platform for local sandboxes
@y
- Windows 11
- 64 ビットIntel または AMD プロセッサー
- ローカルサンドボックスでは Windows ハイパーバイザープラットフォーム
@z

@x
To run local sandboxes, open an elevated PowerShell prompt and turn on Windows
Hypervisor Platform:
@y
ローカルサンドボックスを実行するには、管理権限による PowerShell を実行して Windows のハイパーバイザープラットフォームを有効にします。
@z

% snip command...

@x
### Linux
@y
### Linux
@z

@x
- Ubuntu 24.04 or later
- A 64-bit Intel or AMD processor, or a 64-bit Arm processor
- For local sandboxes, KVM hardware virtualization supported and turned on by
  the CPU, and your user account in the `kvm` group
@y
- Ubuntu 24.04 またはそれ以降
- 64 ビット Intel または AMD プロセッサー、あるいは 64 ビット Arm プロセッサー
- ローカルサンドボックスでは、サポートされている KVM ハードウェア仮想化機能を有効化し、ユーザーアカウントは `kvm` グループに所属
@z

@x
To run local sandboxes inside a virtual machine or virtual desktop
infrastructure environment, the environment must support nested virtualization.
Cloud sandboxes don't require this setup.
@y
仮想マシンあるいは仮想デスクトップインフラストラクチャー環境においてローカルサンドボックスを実行するには、その環境がネスト化された仮想環境をサポートしていなければなりません。
クラウドサンドボックスでは、この環境は不要です。
@z

@x
For local sandboxes, verify that KVM is available:
@y
ローカルサンドボックスにおいては KVM が利用可能かどうかを確認します。
@z

% snip command...

@x
A working setup shows `kvm_intel`, `kvm_amd`, `kvm_arm64`, or `kvm` in the
output. If the output is empty, run `kvm-ok` for diagnostics. The local sandbox
runtime requires KVM to start.
@y
正常に設定できていれば、出力結果には `kvm_intel`、`kvm_amd`、`kvm_arm64`、`kvm` といった表示が含まれているはずです。
もし何も出力されなければ、診断のために `kvm-ok` を実行します。
ローカルサンドボックスでは、実行時に KVM が起動していることが必要となります。
@z

@x
Add your user to the `kvm` group:
@y
ユーザーアカウントを `kvm` グループに追加します。
@z

% snip command...

@x
Sign out and back in, or run `newgrp kvm`, for the group change to take effect.
@y
グループ変更を有効にするために、一度サインアウトしてから再度サインインするか、あるいは `newgrp kvm` を実行します。
@z

@x
## Install on macOS
@y
## macOS へのインストール {#install-on-macOS}
@z

@x
Install `sbx` using Homebrew:
@y
Homebrew を使って `sbx` をインストールします。
@z

% snip command...

@x
## Install on Windows
@y
## Windows へのインストール {#install-on-windows}
@z

@x
### Install for the current user
@y
### カレントユーザー向けのインストール {#install-for-the-current-user}
@z

@x
Install `sbx` using Windows Package Manager:
@y
Windows パッケージマネージャーを使って `sbx` をインストールします。
@z

% snip command...

@x
WinGet installs the per-user `DockerSandboxes.msi` package in
`%LOCALAPPDATA%\DockerSandboxes` and adds its `bin` directory to your user
`PATH`. You can install it without administrator privileges.
@y
WinGet は個別のユーザー向けに `DockerSandboxes.msi` パッケージを `%LOCALAPPDATA%\DockerSandboxes` にインストールします。
そしてその `bin` ディレクトリをユーザーの `PATH` に追加します。
このインストールにおいて管理者権限は不要です。
@z

@x
### Install for all users
@y
### 全ユーザー向けのインストール {#install-for-all-users}
@z

@x
For administrator-managed deployments, download
`DockerSandboxesMachine.msi` from the
[Docker Sandboxes releases](https://github.com/docker/sbx-releases/releases).
From an elevated PowerShell prompt, install the package silently:
@y
管理者により管理された開発環境に対しては、`DockerSandboxesMachine.msi` を [Docker Sandboxes リリース](https://github.com/docker/sbx-releases/releases) からダウンロードします。
管理者権限により実行した PowerShell において、メッセージ出力を無効にしてパッケージをインストールします。
@z

% snip command...

@x
The machine-wide package installs in `%ProgramFiles%\DockerSandboxes` and adds
its `bin` directory to the system `PATH`.
@y
マシン全体に向けたインストールでは、そのインストール先は `%ProgramFiles%\DockerSandboxes` となり、その `bin` ディレクトリも、システム `PATH` に追加されます。
@z

@x
A machine-wide upgrade might require restarting Windows if an `sbx` daemon in
another user's session is using the installed files.
@y
マシン全体へのインストールを行った場合、そのアップグレードには Windows の再起動を要する場合があります。
それは `sbx` デーモンが他ユーザーのセッションにおいて起動していて、それがインストール済みファイルを利用していた場合です。
@z

@x
## Install on Ubuntu
@y
## Ubuntu へのインストール {#install-on-ubuntu}
@z

@x
> [!NOTE]
>
> Docker does not test or support Docker Sandboxes on Ubuntu derivatives, such
> as Linux Mint and Pop!_OS. The convenience script can configure an incorrect
> package repository on these distributions.
@y
> [!NOTE]
>
> Docker Sandbox は、Linux Mint や Pop!_OS といった Ubuntu 派生ディストリビューションではテストされておらず、サポートも行われません。
> そのようなディストリビューションにおいては、便利スクリプトが誤ったパッケージリポジトリを指し示している場合があります。
@z

@x
You can install `sbx` with Docker Engine or install only the `sbx` package.
@y
`sbx` のインストールは、Docker Engine とともにインストールするか、`sbx` パッケージのみをインストールすることができます。
@z

@x
### Install Docker Engine and SBX
@y
### Docker Engine と sbx のインストール {#install-docker-engine-and-sbx}
@z

@x
Run Docker's convenience script with `SBX=1` to install Docker Engine and the
`docker-sbx` package together:
@y
`SBX=1` を指定して便利スクリプトを実行すると、Docker Engine と `docker-sbx` パッケージを同時にインストールします。
@z

% snip command...

@x
### Install SBX only
@y
### sbx のみのインストール {#install-sbx-only}
@z

@x
To install `sbx` without Docker Engine on the host, add Docker's `apt`
repository and install the `docker-sbx` package:
@y
ホスト上への Docker Engine のインストールをせずに `sbx` をインストールするには、Docker 用 `apt` リポジトリを追加して `docker-sbx` パッケージをインストールします。
@z

% snip command...

@x
## Install from release artifacts
@y
## リリースパッケージからのインストール {#install-from-release-artifacts}
@z

@x
To install `sbx` from a package or archive, follow the
[manual installation instructions](https://github.com/docker/sbx-releases#manual-install-from-release-artifacts).
The availability of a Linux release artifact does not indicate that Docker
tests or supports the corresponding distribution.
@y
`sbx` をパッケージまたはアーカイブからインストールするには、[手動でのインストール手順](https://github.com/docker/sbx-releases#manual-install-from-release-artifacts) に従って操作を進めます。
Linux 向けリリースがあるからといって、Docker が対応するディストリビューションにおけるテストやサポートを行っているわけではありません。
@z

@x
## Sign in
@y
## サインイン {#sign-in}
@z

@x
Sign in to Docker:
@y
Docker にサインインします。
@z

% snip command...

@x
The command opens a browser for Docker OAuth. See [Why do I need to sign in?](/manuals/sandboxes/faq.md#why-do-i-need-to-sign-in)
for how Docker Sandboxes uses your account.
@y
コマンドを実行すると、ブラウザー上に Docker OAuth が表示されます。
Docker Sandbox どのようにアカウントを扱うかについては、[サインインはなぜ必要なのか？](/manuals/sandboxes/faq.md#why-do-i-need-to-sign-in) を参照してください。
@z

@x
For CI or headless environments without a browser, see
[Sign in with a personal access token](workflows/automation.md).
@y
ブラウザーを利用できない CI またはヘッドレス環境については [パーソナルアクセストークンを使ったサインイン](workflows/automation.md) を参照してください。
@z

@x
If you're following [Get started with Docker Sandboxes](/manuals/sandboxes/get-started.md#start-locally),
return to the walkthrough to choose an agent. For launch commands and model
options, see [Launch a coding agent with the CLI](start.md).
@y
サインインした後は、[ローカルサンドボックスの起動](get-started.md) または
[クラウドサンドボックスをはじめよう](cloud/_index.md#get-started) に進んでください。

[Docker Sandbox をはじめよう](/manuals/sandboxes/get-started.md#start-locally) を進めている場合は、ウォークスルーに戻ってエージェントを選んでください。
コマンド実行やモデルのオプションについては、[CLI を使ったコーディングエージェントの実行](start.md) を参照してください。
@z
