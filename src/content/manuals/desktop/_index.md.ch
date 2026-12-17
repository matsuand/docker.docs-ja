%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

% __SUBDIR__ 対応

@x
title: Docker Desktop
@y
title: Docker Desktop
@z

@x
description: Explore Docker Desktop, what it has to offer, and its key features. Take the next step by downloading or find additional resources
keywords: how to use docker desktop, what is docker desktop used for, what does docker
  desktop do, using docker desktop
@y
description: Docker Desktop を操作して、何が出来るのか、その機能を確認してください。そしてその次にはさまざまな情報をダウンロードしたり探し出したりしてください。
keywords: how to use docker desktop, what is docker desktop used for, what does docker
  desktop do, using docker desktop
@z

% grid

@x
- title: Install Docker Desktop
  description: |
    Install Docker Desktop on
    [Mac](/desktop/setup/install/mac-install/),
    [Windows](/desktop/setup/install/windows-install/), or
    [Linux](/desktop/setup/install/linux/).
  icon: download
@y
- title: Docker Desktop のインストール
  description: |
    [Mac](__SUBDIR__/desktop/setup/install/mac-install/),
    [Windows](__SUBDIR__/desktop/setup/install/windows-install/),
    [Linux](__SUBDIR__/desktop/setup/install/linux/) に Docker Desktop をインストールします。
  icon: download
@z

@x
- title: Learn about Docker Desktop
  description: Navigate Docker Desktop.
  icon: search
  link: /desktop/use-desktop/
@y
- title: Docker Desktop について学ぶ
  description: Docker Desktop を学びます。
  icon: search
  link: __SUBDIR__/desktop/use-desktop/
@z

@x
- title: Explore its key features
  description: |
    Find information about [Networking](/desktop/features/networking/), [Docker VMM](/desktop/features/vmm/), [WSL](/desktop/features/wsl/), and more.
  icon: layout-grid
@y
- title: 主要機能を確認
  description: |
    [ネットワーク機能](__SUBDIR__/desktop/features/networking/), [Docker VMM](__SUBDIR__/desktop/features/vmm/), [WSL](__SUBDIR__/desktop/features/wsl/) などについて確認してください。
  icon: layout-grid
@z

@x
- title: Browse common FAQs
  description: Explore general FAQs or FAQs for specific platforms.
  icon: circle-help
  link: /desktop/troubleshoot-and-support/faqs/general/
@y
- title: 一般的な FAQ の確認
  description: 一般的な FAQ や特定プラットフォームの FAQ を確認します。
  icon: circle-help
  link: __SUBDIR__/desktop/troubleshoot-and-support/faqs/general/
@z

@x
- title: Troubleshoot
  description: Learn how to troubleshoot issues with Docker Desktop.
  icon: bug
  link: /desktop/troubleshoot-and-support/troubleshoot/
@y
- title: トラブルシューティング
  description: Learn how to troubleshoot issues with Docker Desktop.
  icon: bug
  link: __SUBDIR__/desktop/troubleshoot-and-support/troubleshoot/
@z

@x
- title: Give feedback
  description: Provide feedback on Docker Desktop or Docker Desktop features.
  icon: message-square
  link: /desktop/troubleshoot-and-support/feedback/
@y
- title: フィードバック
  description: Docker Desktop やその機能についてのフィードバックを行います。
  icon: message-square
  link: __SUBDIR__/desktop/troubleshoot-and-support/feedback/
@z

@x
- title: CLI reference
  description: Find commands and options for managing Docker Desktop from your terminal.
  icon: terminal
  link: /reference/cli/docker/desktop/
@y
- title: CLI リファレンス
  description: Find commands and options for managing Docker Desktop from your terminal.
  icon: terminal
  link: __SUBDIR__/reference/cli/docker/desktop/
@z

@x
- title: View the release notes
  description: Find out about new features, improvements, and bug fixes.
  icon: file-plus
  link: /desktop/release-notes/
@y
- title: リリースノートの確認
  description: 新機能、機能改善、バグフィックスを確認します。
  icon: file-plus
  link: __SUBDIR__/desktop/release-notes/
@z

@x
Docker Desktop is a one-click-install application for your Mac, Linux, or Windows environment
that lets you build, share, and run containerized applications and microservices. 
@y
Docker Desktop は Mac、Linux、Windows にワンクリックでインストールできるアプリケーションです。
これにより、コンテナー化アプリケーションやマイクロサービスを構築し共有することができます。
@z

@x
It provides a straightforward interface for managing your containers, applications, and images directly from your machine.
@y
自マシンから直接、コンテナー、アプリケーション、イメージを管理する簡単なインターフェースを提供しています。
@z

@x
Docker Desktop reduces the time spent on complex setups so you can focus on writing code. It takes care of port mappings, file system concerns, and other default settings, and is regularly updated with bug fixes and security updates.
@y
Docker Desktop を用いることで複雑な環境準備に費やす時間が軽減されるため、コーディングに集中することができます。
Docker Desktop はポートマッピング、ファイルシステム関連、諸々のデフォルト設定などの操作をサポートし、バグ修正やセキュリティアップデートを定期的に提供します。
@z

@x
Docker Desktop integrates with your preferred development tools and languages, and gives you access to a vast ecosystem of trusted images and templates via Docker Hub. This empowers teams to accelerate development, automate builds, enable CI/CD workflows, and collaborate securely through shared repositories.
@y
Docker Desktop は使い慣れた開発ツールやプログラミング言語を統合します。
また Docker Hub を通じて、信頼性の高いイメージやテンプレートを活用する膨大なエコシステムを利用可能にします。
ここからはチーム開発の加速、ビルドの自動化、CI/CD ワークフローの実現が可能となり、共有リポジトリを通じて安全に連携できるようになります。
@z

@x
> [!TIP]
>
> **Docker Desktop has a new look**
>
> Docker Desktop version 4.103.0 introduces a faster, cleaner way to work. You can return to the classic UI with the **Switch to classic UI** button in the top-right of the new dashboard.
@y
> [!TIP]
>
> **Docker Desktop has a new look**
>
> Docker Desktop version 4.103.0 introduces a faster, cleaner way to work. You can return to the classic UI with the **Switch to classic UI** button in the top-right of the new dashboard.
@z

@x
## Key features
@y
## Docker Desktop の主要機能 {#key-features}
@z

@x
* Ability to containerize and share any application on any cloud platform, in multiple languages and frameworks.
* Quick installation and setup of a complete Docker development environment.
* Includes the latest version of Kubernetes.
* On Windows, the ability to toggle between Linux and Windows containers to build applications.
* Fast and reliable performance.
* Ability to work natively on Linux through WSL 2 on Windows machines.
* Volume mounting for code and data, including file change notifications and easy access to running containers on the localhost network.
@y
* どのようなクラウドプラットフォーム上においても、いろいろなアプリケーションをコンテナー化し共有することができます。複数のプログラミング言語やフレームワークにも対応します。
* 完全な Docker 開発環境を、すばやくインストールし設定することができます。
* 最新版の Kubernetes を提供します。
* Windows においは、Linux と Windows のコンテナーを切り替えてアプリケーションを構築できます。
* 高速かつ信頼できる性能を提供します。
* Windows マシン上の WSL 2 を通じて、Linux ネイティブのように機能します。
* ソースコードやデータに対してボリュームマウントを可能にします。
  ファイル更新の通知機能や、ローカルホストのネットワーク上で稼動するコンテナーへの簡単なアクセス機能を提供します
@z

@x
## Products included in Docker Desktop
@y
## Docker Desktop 内の製品 {#products-included-in-docker-desktop}
@z

@x
- [Docker Engine](/manuals/engine/_index.md)
- [Docker Compose](/manuals/compose/_index.md)
- [Docker Build](/manuals/build/_index.md)
- [Kubernetes](https://github.com/kubernetes/kubernetes/)
- [Gordon](/manuals/ai/gordon/_index.md)
- [Docker Offload](/manuals/offload/_index.md)
- Docker CLI plugin
- [Docker Scout](../scout/_index.md)
@y
- [Docker Engine](/manuals/engine/_index.md)
- [Docker Compose](/manuals/compose/_index.md)
- [Docker Build](/manuals/build/_index.md)
- [Kubernetes](https://github.com/kubernetes/kubernetes/)
- [Gordon](/manuals/ai/gordon/_index.md)
- [Docker Offload](/manuals/offload/_index.md)
- Docker CLI プラグイン
- [Docker Scout](../scout/_index.md)
@z

@x
## Explore the docs
@y
## Explore the docs
@z
