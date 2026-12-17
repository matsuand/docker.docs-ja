%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

% __SUBDIR__ 対応

@x
description: Understand what you can do with the Containers view on Docker Dashboard
keywords: Docker Dashboard, manage, containers, gui, dashboard, images, user manual
title: Explore the Containers view in Docker Desktop
linkTitle: Containers
@y
description: Docker Dashboard の Containers (コンテナー) 画面において何をするのかについて理解します。
keywords: Docker Dashboard, manage, containers, gui, dashboard, images, user manual
title: Docker Desktop におけるコンテナー画面の確認
linkTitle: コンテナー
@z

@x
The **Containers** view lists all running and stopped containers and applications. It provides a clean interface to manage the lifecycle of your containers, interact with running applications, and inspect Docker objects—including Docker Compose apps.
@y
**Containers** (コンテナー) 画面には、実行中または停止中のコンテナーやアプリケーションが一覧表示されます。
この画面では分かり易いインターフェースを通じて、コンテナーのライフサイクルの管理、実行中コンテナーとの対話、Docker オブジェクトを含んだ Docker Compose アプリケーションの確認を行う各種機能を提供します。
@z

@x
Use the **Search** field to find a specific container or Compose project by name.
@y
**Search** (検索) 欄を利用すれば、コンテナーや Compose プロジェクトを名前検索することができます。
@z

@x
The toolbar also lets you show either all, running, or stopped containers.
@y
The toolbar also lets you show either all, running, or stopped containers.
@z

@x
Compose apps are grouped in the grid with an expand/collapse control. Selecting a project's checkbox selects or deselects all of its containers together.
@y
Compose におけるアプリはグリッド内においてグルーピングされており、開く/閉じるのコントロールが付いています。
プロジェクトのチェックボックスを選択すれば、そのコンテナーすべてを選択あるいは選択解除することができます。
@z

@x
## Container actions
@y
## コンテナー操作 {#container-actions}
@z

@x
Use the **Search** field to find a specific container by name.
@y
**Search** (検索) 欄を利用すれば、コンテナーを名前検索することができます。
@z

@x
From the **Containers** view, you can:
@y
**Containers** (コンテナー) 画面では以下のことを行います。
@z

@x
- Start, stop, pause, resume, or restart containers
- View the associated Docker image
- Delete containers
- Open the port exposed by the container in a browser
- Run a Compose project
@y
- コンテナーの起動、停止、復元、再起動。
- 関連する Docker イメージの表示。
- コンテナーの削除。
- ブラウザー上に公開するコンテナーのポート。
- Compose プロジェクトの実行。
@z

@x
From a Compose project's row, you get a similar set of actions scoped to the whole project: start/stop, pause, restart, view details, delete.
@y
Compose プロジェクトの行では、プロジェクト全体に関する操作を行うことができます。
起動/停止、一時停止、再起動、詳細表示、削除などです。
@z

@x
The **Disk** tab in the **Resources** view provides a detailed look at how much disk usage your containers take up and what is safe to reclaim.
@y
The **Disk** tab in the **Resources** view provides a detailed look at how much disk usage your containers take up and what is safe to reclaim.
@z

@x
In the classic UI:
- If [Gordon](/manuals/ai/gordon/_index.md) is available, each row can surface AI-suggested diagnostic questions and flag detected issues, such as "Container exited with an error" or "Container keeps restarting."
- You can monitor your containers' CPU and memory usage over time. This can help you understand if something is wrong with your containers or if you need to allocate additional resources. 
@y
In the classic UI:
- If [Gordon](/manuals/ai/gordon/_index.md) is available, each row can surface AI-suggested diagnostic questions and flag detected issues, such as "Container exited with an error" or "Container keeps restarting."
- You can monitor your containers' CPU and memory usage over time. This can help you understand if something is wrong with your containers or if you need to allocate additional resources. 
@z

@x
## Inspect a container
@y
## コンテナーの詳細確認 {#inspect-a-container}
@z

@x
You can obtain detailed information about the container when you select it.
@y
コンテナーを選択すれば、コンテナーの詳細情報を見ることができます。
@z

@x
### Logs
@y
### Logs タブ {#logs}
@z

@x
Select **Logs** to view output from the container in real time. While viewing logs, you can:
@y
**Logs** (ログ) 画面を開くと、コンテナーからの出力をリアルタイムに確認できます。
ログ確認では以下のことが可能です。
@z

@x
- Use `Cmd + f`/`Ctrl + f` to open the search bar and find specific entries.
  Search matches are highlighted in yellow.
- Press `Enter` or `Shift + Enter` to jump to the next or previous search match
  respectively. 
- Use the **Copy** icon in the top right-hand corner to copy all the logs to
  your clipboard.
- Show timestamps
- Use the **Clear terminal** icon in the top right-hand corner to clear the
  logs terminal. Available in the classic UI.
- Select and view external links that may be in your logs. 
@y
- `Cmd + f`/`Ctrl + f` を実行すると検索バーが開くので、特定エントリーを検索することができます。
  検索結果では検索ワードが黄色でハイライト表示されます。
- `Enter` または `Shift + Enter` を入力すれば、それぞれ次の検索結果または前の検索結果にジャンプします。
- 最上段右端にある **Copy** (コピー) アイコンを使って、全ログ内容をクリップボードにコピーできます。
- タイムスタンプが表示されます。
- 最上段右端にある **Clear terminal** (端末クリア) アイコンを使えば、ログ端末をクリアします。
- ログ内に外部リンクがあれば、選択および参照することができます。
@z

@x
You can refine your view by:
@y
以下のようにして画面表示を工夫できます。
@z

@x
- Filtering logs for specific containers, if you're running a multi-container application.
- Using regular expressions or exact match search terms
@y
- マルチコンテナーアプリケーションを稼働させている場合に、特定コンテナーのログのみを抽出できます。
- 完全一致の検索語や正規表現を使って検索できます。
@z

@x
### Info
@y
### Info
@z

@x
Select **Info** (**Inspect** in the classic UI) to view low-level information about the container. It displays the local path, version number of the image, SHA-256, port mapping, and other details.
@y
Select **Info** (**Inspect** in the classic UI) to view low-level information about the container. It displays the local path, version number of the image, SHA-256, port mapping, and other details.
@z

@x
### Stats
@y
### Stats
@z

@x
The **Stats** tab displays information about a container's resource utilization. You can see how much CPU, memory, network and disk space your container is using over time. The **Resources** view in the left-hand sidebar offers stats on your total usage from all your running containers.
@y
The **Stats** tab displays information about a container's resource utilization. You can see how much CPU, memory, network and disk space your container is using over time. The **Resources** view in the left-hand sidebar offers stats on your total usage from all your running containers.
@z

@x
### Shell
@y
### Shell
@z

@x
If you have not enabled Docker Debug in settings, the **Shell** tab is shown (**Exec** tab in the classic UI). It lets you quickly run commands within your running container.
@y
If you have not enabled Docker Debug in settings, the **Shell** tab is shown (**Exec** tab in the classic UI). It lets you quickly run commands within your running container.
@z

@x
Using the **Shell** tab is the same as running one of the following commands:
@y
Using the **Shell** tab is the same as running one of the following commands:
@z

@x
- `docker exec -it <container-id> /bin/sh`
- `docker exec -it <container-id> cmd.exe` when accessing Windows containers
@y
- `docker exec -it <container-id> /bin/sh`
- `docker exec -it <container-id> cmd.exe` when accessing Windows containers
@z

@x
For more details, see the [`docker exec` CLI reference](/reference/cli/docker/container/exec/).
@y
For more details, see the [`docker exec` CLI reference](__SUBDIR__/reference/cli/docker/container/exec/).
@z

@x
If you have enabled Docker Debug in settings, or toggled on **Debug mode** to the right of the tab options, the **Debug** tab displays. 
@y
If you have enabled Docker Debug in settings, or toggled on **Debug mode** to the right of the tab options, the **Debug** tab displays. 
@z

@x
Debug mode has several advantages, such as:
@y
Debug mode has several advantages, such as:
@z

@x
- A customizable toolbox. The toolbox comes with many standard Linux tools
  pre-installed, such as `vim`, `nano`, `htop`, and `curl`. For more details, see the [`docker debug` CLI reference](/reference/cli/docker/debug/).
- The ability to access containers that don't have a shell, for example, slim or
  distroless containers.
@y
- A customizable toolbox. The toolbox comes with many standard Linux tools
  pre-installed, such as `vim`, `nano`, `htop`, and `curl`. For more details, see the [`docker debug` CLI reference](__SUBDIR__/reference/cli/docker/debug/).
- The ability to access containers that don't have a shell, for example, slim or
  distroless containers.
@z

@x
To use debug mode:
@y
To use debug mode:
@z

@x
- In the new UI, select the container, then turn on the **Debug mode** toggle on the **Shell** tab.
- In the classic UI, select the container and then select the **Debug** tab.
@y
- In the new UI, select the container, then turn on the **Debug mode** toggle on the **Shell** tab.
- In the classic UI, select the container and then select the **Debug** tab.
@z

@x
To use debug mode by default, navigate to
the **General** tab in **Settings** and select the **Enable Docker Debug by
default** option.
@y
To use debug mode by default, navigate to
the **General** tab in **Settings** and select the **Enable Docker Debug by
default** option.
@z

@x
### Files
@y
### Files
@z

@x
Select **Files** to explore the filesystem of running containers. You
can also:
@y
**Files** を選択すれば、実行コンテナー内のファイルシステムを確認できます。
またそれ以外にも以下のことが可能です。
@z

@x
- See which files have been recently added, modified, or deleted
- Edit a file straight from the built-in editor
- Drag and drop files and folders between the host and the container
- Delete unnecessary files when you right-click on a file
- Download files and folders from the container straight to the host
@y
- 直近において追加、修正、削除されたファイルが何なのかを確認できます。
- ビルトインエディターを使って直接ファイルを編集することができます。
- ホストとコンテナー間において、ファイルやフォルダーをドラッグドロップできます。
- 必要のないファイルは右クリックメニューを使って削除することができます。
- コンテナー内のファイルやフォルダーを、ホストに向けて直接ダウンロードすることができます。
@z

@x
## Additional resources
@y
## その他の情報 {#additional-resources}
@z

@x
- [What is a container](https://docs.docker.com/learn/content/what-is-a-container/)
- [Run multi-container applications](https://docs.docker.com/learn/content/run-a-multi-container-app-with-compose/)
@y
- [What is a container (コンテナーとは何か)](https://docs.docker.com/learn/content/what-is-a-container/)
- [Run multi-container applications (マルチコンテナーアプリケーションの実行)](https://docs.docker.com/learn/content/run-a-multi-container-app-with-compose/)
@z
