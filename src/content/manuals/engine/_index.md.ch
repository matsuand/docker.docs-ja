%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

% __SUBDIR__ 対応

@x
title: Docker Engine
@y
title: Docker Engine
@z

@x
description: Find a comprehensive overview of Docker Engine, including how to install, storage details, networking, and more
keywords: Engine
@y
description: Find a comprehensive overview of Docker Engine, including how to install, storage details, networking, and more
keywords: Engine
@z

% grid:

@x
- title: Install Docker Engine
  description: Learn how to install the open source Docker Engine for your distribution.
  icon: download
  link: /engine/install
@y
- title: Docker Engine のインストール
  description: 手元のディストリビューションにオープンソースの Docker Engine をインストールする方法について学びます。
  icon: download
  link: __SUBDIR__/engine/install
@z

@x
- title: Storage
  description: Use persistent data with Docker containers.
  icon: database
  link: /storage
@y
- title: ストレージ
  description: Docker コンテナーにおけるデータを保存します。
  icon: database
  link: __SUBDIR__/storage
@z

@x
- title: Networking
  description: Manage network connections between containers.
  icon: server
  link: /network
@y
- title: ネットワーク
  description: コンテナー間でのネットワーク接続を管理します。
  icon: server
  link: __SUBDIR__/network
@z

@x
- title: Container logs
  description: Learn how to view and read container logs.
  icon: file-text
  link: /config/containers/logging/
@y
- title: コンテナーのログ
  description: コンテナーのログを参照し読む方法について学びます。
  icon: file-text
  link: __SUBDIR__/config/containers/logging/
@z

@x
- title: Prune
  description: Tidy up unused resources.
  icon: scissors
  link: /config/pruning
@y
- title: prune （取り除き）
  description: 未使用のリソースを取り除きます。
  icon: scissors
  link: __SUBDIR__/config/pruning
@z

@x
- title: Configure the daemon
  description: Delve into the configuration options of the Docker daemon.
  icon: sliders-horizontal
  link: /config/daemon
@y
- title: デーモンを設定します。
  description: Docker デーモンの設定オプションについて学びます。
  icon: sliders-horizontal
  link: __SUBDIR__/config/daemon
@z

@x
- title: Rootless mode
  description: Run Docker without root privileges.
  icon: shield-check
  link: /engine/security/rootless
@y
- title: rootless モード
  description: root 権限なしに Docker を実行します。
  icon: shield-check
  link: __SUBDIR__/engine/security/rootless
@z

@x
- title: Deprecated features
  description: Find out what features of Docker Engine you should stop using.
  icon: folder-minus
  link: /engine/deprecated/
@y
- title: 非推奨の機能
  description: Docker Engine における機能のうち、利用を中止すべきものについて検索します。
  icon: folder-minus
  link: __SUBDIR__/engine/deprecated/
@z

@x
- title: Release notes
  description: Read the release notes for the latest version.
  icon: file-plus
  link: /engine/release-notes
@y
- title: リリースノート
  description: 最新版に対するリリースノートを確認します。
  icon: file-plus
  link: __SUBDIR__/engine/release-notes
@z

@x
- title: CLI reference
  description: Find commands and options for managing images, containers, networks, and volumes.
  icon: terminal
  link: /reference/cli/docker/
@y
- title: CLI リファレンス
  description: Find commands and options for managing images, containers, networks, and volumes.
  icon: terminal
  link: __SUBDIR__/reference/cli/docker/
@z

@x
- title: Daemon reference
  description: Find startup options and configuration settings for `dockerd`.
  icon: terminal
  link: /reference/cli/dockerd/
@y
- title: Daemon リファレンス
  description: Find startup options and configuration settings for `dockerd`.
  icon: terminal
  link: __SUBDIR__/reference/cli/dockerd/
@z

@x
Docker Engine is an open source containerization technology for building and
containerizing your applications. Docker Engine acts as a client-server
application with:
@y
Docker Engine はオープンソースによるコンテナー技術であり、アプリケーションの構築とコンテナー化を行います。
Docker Engine はクライアントサーバーアプリケーションとして動作し、以下を提供します。
@z

@x
- A server with a long-running daemon process
  [`dockerd`](/reference/cli/dockerd).
- APIs which specify interfaces that programs can use to talk to and instruct
  the Docker daemon.
- A command line interface (CLI) client
  [`docker`](/reference/cli/docker/).
@y
- デーモンプロセス [`dockerd`](__SUBDIR__/reference/cli/dockerd) を長期にわたって動作させるサーバー。
- アプリケーションプログラムが Docker デーモンとやりとりしたり指示したりするためのインターフェースとなる API。
- コマンドラインインターフェース (CLI) クライアントである [`docker`](__SUBDIR__/reference/cli/docker/)。
@z

@x
The CLI uses [Docker APIs](/reference/api/engine/_index.md) to control or interact with the Docker
daemon through scripting or direct CLI commands. Many other Docker applications
use the underlying API and CLI. The daemon creates and manages Docker objects,
such as images, containers, networks, and volumes.
@y
CLI は [Docker API](reference/api/engine/_index.md) を利用して、Docker デーモンの制御ややりとりを行います。
これはスクリプト処理や CLI コマンドの直接操作によって行います。
これ以外の Docker アプリケーションの多くが API や CLI を利用しています。
デーモンからは、イメージ、コンテナー、ネットワーク、ボリュームといった Docker オブジェクトが生成され管理されます。
@z

@x
## Licensing
@y
## ライセンス {#licensing}
@z

@x
Commercial use of Docker Engine obtained via Docker Desktop
within larger enterprises (exceeding 250 employees OR with annual revenue surpassing
$10 million USD), requires a [paid subscription](https://www.docker.com/pricing?ref=Docs&refAction=DocsEngine).
Apache License, Version 2.0. See [LICENSE](https://github.com/moby/moby/blob/master/LICENSE) for the full license.
@y
Commercial use of Docker Engine obtained via Docker Desktop
within larger enterprises (exceeding 250 employees OR with annual revenue surpassing
$10 million USD), requires a [paid subscription](https://www.docker.com/pricing?ref=Docs&refAction=DocsEngine).
Apache License, Version 2.0 ライセンスの全文は [LICENSE](https://github.com/moby/moby/blob/master/LICENSE) を参照してください。
@z
