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
## Toolbar and grid
@y
## ツールバーとグリッド {#toolbar-and-grid}
@z

@x
Use the **Search** field to find a specific container or Compose project by name.
@y
**Search** (検索) 欄を利用すれば、コンテナーや Compose プロジェクトを名前検索することができます。
@z

@x
The toolbar also lets you:
@y
ツールバーでは他にも以下のことができます。
@z

@x
- Toggle **Only show running containers** to hide stopped containers from the grid.
- Customize the grid using the **Columns** button. You can show, hide, or reorder columns, including live stats like CPU %, memory usage/limit, memory %, disk read/write, network I/O, PIDs, and last-started time. Column choices persist between sessions.
- Select multiple containers or Compose projects using the row checkboxes, then use the bulk actions toolbar to start, pause, stop, or delete everything selected at once.
@y
- **Only show running containers** (実行中コンテナーのみ表示) のトグルスイッチにより、停止中コンテナーをグリッドから非表示にできます。
- **Columns** (カラム) ボタンを使ってグリッド表示をカスタマイズできます。
  各カラムの表示/非表示、並べ替えを行います。
  これ以外にも CPU %、メモリ利用状況/上限、メモリ %、ディスク読み書き、ネットワーク I/O、PID、最終起動時間、といった稼働情報を確認できます。
  カラムの表示設定はセッションが変わっても維持されます。
- 各行のチェックボックスを複数チェックすることにより、コンテナーや Compose プロジェクトを複数選択できます。
  そしてツールバーでの一括操作を通じて、複数選択したものに対しての起動、一時停止、停止、削除をいっきに行うことができます。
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
From the **Containers** view you can:
@y
**Containers** (コンテナー) 画面では以下のことを行います。
@z

@x
- Start, stop, pause, resume, or restart containers
- View image packages and CVEs
- Delete containers
- Open a terminal in the container
- Open the port exposed by the container in a browser
- Copy the `docker run` command for reuse or modification
- Use [Docker Debug](#execdebug)
@y
- コンテナーの起動、停止、復元、再起動。
- イメージのパッケージや CVE の確認。
- コンテナーの削除。
- コンテナー上でのターミナル起動。
- ブラウザー上でコンテナーが受け付けているポートへのアクセス。
- 再利用や修正のための `docker run` コマンドのコピー。
- [Docker Debug](#execdebug) の利用。
@z

@x
From a Compose project's row, you get a similar set of actions scoped to the whole project: start/stop, pause, restart, view details, delete, and if [VS Code](https://code.visualstudio.com/) is set as your default editor, **Open in VS Code**.
@y
Compose プロジェクトの行では、プロジェクト全体に関する操作を行うことができます。
起動/停止、一時停止、再起動、詳細表示、削除などです。
デフォルトエディターとして [VS Code](https://code.visualstudio.com/) を利用している場合は **Open in VS Code** (VS Code で開く) を実行できます。
@z

@x
If [Gordon](/manuals/ai/gordon/_index.md) is available, each row can surface AI-suggested diagnostic questions and flag detected issues, such as "Container exited with an error" or "Container keeps restarting."
@y
[Gordon](/manuals/ai/gordon/_index.md) が利用可能な場合、各行には AI が提案する診断結果の質問が表示されます。
また "Container exited with an error" (コンテナーが異常終了) や "Container keeps restarting" (コンテナーは再起動の繰り返し中) など、検出された問題にフラグが立てられます。
@z

@x
## Resource usage
@y
## リソース利用状況 {#resource-usage}
@z

@x
From the **Containers** view you can monitor your containers' CPU and memory usage over time. This can help you understand if something is wrong with your containers or if you need to allocate additional resources. 
@y
**Containers** (コンテナー) 画面からは、コンテナーの CPU やメモリの使用状況を継続して監視することができます。
この機能を利用すれば、コンテナーに不具合があった場合に確認することができます。
そして必要に応じて新たなリソースを追加で割り当てることもできます。
@z

@x
When you [inspect a container](#inspect-a-container), the **Stats** tab displays further information about a container's resource utilization. You can see how much CPU, memory, network and disk space your container is using over time.
@y
[コンテナーの確認](#inspect-a-container) を行うにあたって、**Stats** (統計情報) タブを表示すると、コンテナーのリソース利用状況についての詳細情報を確認することができます。
CPU メモリがどれくらいあるのか、ネットワークやディスクスペースをどれだけ利用しているのかを継続して確認することができます。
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
From here, you can use the quick action buttons to perform various actions such as pause, resume, start or stop, or explore the **Logs**, **Inspect**, **Bind mounts**, **Debug**, **Files**, and **Stats** tabs. 
@y
そこから先では簡単なボタン操作によって、いろいろな処理を実行できます。
たとえば一時停止、再開、起動または停止ができるほか、**Logs** (ログ) 参照、**Inspect** (確認)、**Bind mounts** (バインド)、**Debug** (デバッグ)、**Files** (ファイル)、**Stats** (統計情報) といったタブ画面が用意されています。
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
  logs terminal. 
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
### Inspect
@y
### Inspect
@z

@x
Select **Inspect** to view low-level information about the container. It displays the local path, version number of the image, SHA-256, port mapping, and other details.
@y
**Inspect** を利用すると、コンテナーにおけるログレベルごとの情報を確認できます。
そこにはローカルパス、イメージのバージョン番号、SHA-256、ポートマッピング、といった情報が表示されます。
@z

@x
### Exec/Debug
@y
### Exec/Debug
@z

@x
If you have not enabled Docker Debug in settings, the **Exec** tab displays. It lets you quickly run commands within your running container.
@y
設定として Docker Debug を有効にしていない場合は **Exec** (実行) タブが表示されます。
そこでは、実行コンテナー内でのコマンド実行をすばやく行うことができます。
@z

@x
Using the **Exec** tab is the same as running one of the following commands:
@y
**Exec** (実行) タブを使うことは、以下のコマンドを実行させることと同じです。
@z

@x
- `docker exec -it <container-id> /bin/sh`
- `docker exec -it <container-id> cmd.exe` when accessing Windows containers
@y
- `docker exec -it <container-id> /bin/sh`
- `docker exec -it <container-id> cmd.exe` (Windows コンテナーへのアクセス時)
@z

@x
For more details, see the [`docker exec` CLI reference](/reference/cli/docker/container/exec/).
@y
詳しくは [CLI リファレンスの `docker exec`](__SUBDIR__/reference/cli/docker/container/exec/) を参照してください。
@z

@x
If you have enabled Docker Debug in settings, or toggled on **Debug mode** to the right of the tab options, the **Debug** tab displays. 
@y
Docker Debug を有効にしていた場合、あるいはタブオプションの右にあるトグル **Debug mode** (デバッグモード) をオンにしていた場合は、**Debug** (デバッグ) タブが表示されます。
@z

@x
Debug mode has several advantages, such as:
@y
デバッグモードには以下のような特徴があります。
@z

@x
- A customizable toolbox. The toolbox comes with many standard Linux tools
  pre-installed, such as `vim`, `nano`, `htop`, and `curl`. For more details, see the [`docker debug` CLI reference](/reference/cli/docker/debug/).
- The ability to access containers that don't have a shell, for example, slim or
  distroless containers.
@y
- カスタマイズ可能なツールボックスが提供されます。
  このツールボックスにはあらかじめインストール済みの Linux 標準ツール、たとえば `vim`、`nano`、`htop`、`curl` などが用意されています。
  詳しくは [CLI リファレンスの `docker debug`](__SUBDIR__/reference/cli/docker/debug/) を参照してください。
- シェルを持たないコンテナー、たとえばスリムなもの、ディストロに依存しないものへアクセスする機能が提供されます。
@z

@x
To use debug mode:
@y
デバッグモードを利用するには以下を行います。
@z

@x
- Hover over your running container and under the **Actions** column, select the **Show container actions**
menu. From the drop-down menu, select **Use Docker Debug**.
- Or, select the container and then select the **Debug** tab. 
@y
- 実行中コンテナーの上の **Actions** カラムにマウスを移動します。
  そして **Show container actions** (コンテナーアクション表示) メニューを選択します。
  ドロップダウンメニューの中から **Use Docker Debug** (Docker Debug の利用) を選択します。
- またはコンテナーを選択してから **Debug** タブを開きます。
@z

@x
To use debug mode by default, navigate to
the **General** tab in **Settings** and select the **Enable Docker Debug by
default** option.
@y
デフォルトでデバッグモードを有効にするには **Settings** (設定) 画面の **General** (一般) タブを開いて、**Enable Docker Debug by default** (デフォルトで Docker Debug を有効) オプションを有効にします。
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
