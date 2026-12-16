%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
description: Get started with Docker for Windows. This guide covers system requirements,
  where to download, and instructions on how to install and update.
keywords: docker for windows, docker windows, docker desktop for windows, docker on
  windows, install docker windows, install docker on windows, docker windows 10, docker
  run on windows, installing docker for windows, windows containers, wsl, hyper-v
title: Install Docker Desktop on Windows
linkTitle: Windows
@y
description: Get started with Docker for Windows. This guide covers system requirements,
  where to download, and instructions on how to install and update.
keywords: docker for windows, docker windows, docker desktop for windows, docker on
  windows, install docker windows, install docker on windows, docker windows 10, docker
  run on windows, installing docker for windows, windows containers, wsl, hyper-v
title: Install Docker Desktop on Windows
linkTitle: Windows
@z

@x
> **Docker Desktop terms**
>
> Commercial use of Docker Desktop in larger enterprises (more than 250
> employees OR more than $10 million USD in annual revenue) requires a [paid
> subscription](https://www.docker.com/pricing?ref=Docs&refAction=DocsDesktopWindowsInstall).
@y
> **Docker Desktop 契約条項**
>
> より大きなエンタープライズ向け（従業員 250 名以上、あるいは年間収益 1 千万 US ドル以上）に Docker Desktop を商用利用する場合は、[有償サブスクリプション](https://www.docker.com/pricing?ref=Docs&refAction=DocsDesktopWindowsInstall) が必要です。
@z

@x
This page provides download links, system requirements, and step-by-step installation instructions for Docker Desktop on Windows.
@y
このページでは Docker Desktop for Windows をインストールするための、ダウンロードリンク、システム要件、インストール手順について説明します。
@z

@x
{{< button text="Docker Desktop for Windows - x86_64" url="https://desktop.docker.com/win/main/amd64/Docker%20Desktop%20Installer.exe?utm_source=docker&utm_medium=webreferral&utm_campaign=docs-driven-download-win-amd64" marlin_label="download_exe_click" >}}
{{< button text="Docker Desktop for Windows - x86_64 on the Microsoft Store" url="https://apps.microsoft.com/detail/xp8cbj40xlbwkx?hl=en-GB&gl=GB" >}}
{{< button text="Docker Desktop for Windows - Arm (Early Access)" url="https://desktop.docker.com/win/main/arm64/Docker%20Desktop%20Installer.exe?utm_source=docker&utm_medium=webreferral&utm_campaign=docs-driven-download-win-arm64" marlin_label="download_exe_click" >}}
@y
{{< button text="Docker Desktop for Windows - x86_64" url="https://desktop.docker.com/win/main/amd64/Docker%20Desktop%20Installer.exe?utm_source=docker&utm_medium=webreferral&utm_campaign=docs-driven-download-win-amd64" marlin_label="download_exe_click" >}}
{{< button text="Docker Desktop for Windows - x86_64 on the Microsoft Store" url="https://apps.microsoft.com/detail/xp8cbj40xlbwkx?hl=en-GB&gl=GB" >}}
{{< button text="Docker Desktop for Windows - Arm (Early Access)" url="https://desktop.docker.com/win/main/arm64/Docker%20Desktop%20Installer.exe?utm_source=docker&utm_medium=webreferral&utm_campaign=docs-driven-download-win-arm64" marlin_label="download_exe_click" >}}
@z

@x
_For checksums, see [Release notes](/manuals/desktop/release-notes.md)_
@y
チェックサムについては [リリースノート](/manuals/desktop/release-notes.md) を参照してください。
@z

@x
## System requirements
@y
## システム要件 {#system-requirements}
@z

@x
> [!TIP]
>
> **Which backend should I use?**
>
> Docker Desktop for Windows supports three backends: WSL 2, Hyper-V, and Docker VMM. WSL 2 is the default and works for most users without administrator privileges. Hyper-V is only available with all-users installation. Docker VMM is a container-optimized hypervisor that reclaims idle memory and improves file I/O. For more information, see [Virtual Machine Manager](/manuals/desktop/features/vmm/_index.md).
@y
> [!TIP]
>
> **どちらのバックエンドを使うべきか？**
>
> Docker Desktop for Windows supports three backends: WSL 2, Hyper-V, and Docker VMM. WSL 2 is the default and works for most users without administrator privileges. Hyper-V is only available with all-users installation. Docker VMM is a container-optimized hypervisor that reclaims idle memory and improves file I/O. For more information, see [Virtual Machine Manager](/manuals/desktop/features/vmm/_index.md).
@z

@x
{{< tabs >}}
{{< tab name="WSL 2 backend, x86_64" >}}
@y
{{< tabs >}}
{{< tab name="WSL 2 backend, x86_64" >}}
@z

@x
- WSL version 2.1.5 or later. To check your version, see [WSL: Verification and setup](#wsl-verification-and-setup)
- If you intend to use Enhanced Container Isolation, ensure you’re using WSL version 2.6 or later. This is required because ECI depends on a Linux kernel version of at least 6.3.0, and WSL 2.6+ bundles Linux kernel version 6.6.
- Windows 10 64-bit: Enterprise, Pro, or Education version 22H2 (build 19045).
- Windows 11 64-bit: Enterprise, Pro, or Education version 23H2 (build 22631) or higher.
- The Windows Server service (LanmanServer) must be enabled and its start mode set to **Automatic**.
- Turn on the WSL 2 feature on Windows. For detailed instructions, refer to the
  [Microsoft documentation](https://docs.microsoft.com/en-us/windows/wsl/install-win10).
- The following hardware prerequisites are required to successfully run
  WSL 2 on Windows 10 or Windows 11:
  - 64-bit processor with [Second Level Address Translation (SLAT)](https://en.wikipedia.org/wiki/Second_Level_Address_Translation)
  - 8GB system RAM
  - Enable hardware virtualization in BIOS/UEFI. For more information, see
    [Virtualization](/manuals/desktop/troubleshoot-and-support/troubleshoot/topics.md#docker-desktop-fails-due-to-virtualization-not-working).
@y
- WSL version 2.1.5 or later. To check your version, see [WSL: Verification and setup](#wsl-verification-and-setup)
- If you intend to use Enhanced Container Isolation, ensure you’re using WSL version 2.6 or later. This is required because ECI depends on a Linux kernel version of at least 6.3.0, and WSL 2.6+ bundles Linux kernel version 6.6.
- Windows 10 64-bit: Enterprise, Pro, or Education version 22H2 (build 19045).
- Windows 11 64-bit: Enterprise, Pro, or Education version 23H2 (build 22631) or higher.
- The Windows Server service (LanmanServer) must be enabled and its start mode set to **Automatic**.
- Turn on the WSL 2 feature on Windows. For detailed instructions, refer to the
  [Microsoft documentation](https://docs.microsoft.com/en-us/windows/wsl/install-win10).
- The following hardware prerequisites are required to successfully run
  WSL 2 on Windows 10 or Windows 11:
  - 64-bit processor with [Second Level Address Translation (SLAT)](https://en.wikipedia.org/wiki/Second_Level_Address_Translation)
  - 8GB system RAM
  - Enable hardware virtualization in BIOS/UEFI. For more information, see
    [Virtualization](/manuals/desktop/troubleshoot-and-support/troubleshoot/topics.md#docker-desktop-fails-due-to-virtualization-not-working).
@z

@x
For more information on setting up WSL 2 with Docker Desktop, see [WSL](/manuals/desktop/features/wsl/_index.md).
@y
For more information on setting up WSL 2 with Docker Desktop, see [WSL](/manuals/desktop/features/wsl/_index.md).
@z

@x
> [!NOTE]
>
> Docker only supports Docker Desktop on Windows for those versions of Windows that are still within [Microsoft’s servicing timeline](https://support.microsoft.com/en-us/help/13853/windows-lifecycle-fact-sheet). Docker Desktop is not supported on server versions of Windows, such as Windows Server 2019 or Windows Server 2022. For more information on how to run containers on Windows Server, see [Microsoft's official documentation](https://learn.microsoft.com/virtualization/windowscontainers/quick-start/set-up-environment).
@y
> [!NOTE]
>
> Docker only supports Docker Desktop on Windows for those versions of Windows that are still within [Microsoft’s servicing timeline](https://support.microsoft.com/en-us/help/13853/windows-lifecycle-fact-sheet). Docker Desktop is not supported on server versions of Windows, such as Windows Server 2019 or Windows Server 2022. For more information on how to run containers on Windows Server, see [Microsoft's official documentation](https://learn.microsoft.com/virtualization/windowscontainers/quick-start/set-up-environment).
@z

@x
> [!IMPORTANT]
>
> To run [Windows containers](#windows-containers), you need Windows 10 or Windows 11 Professional or Enterprise edition.
> Windows Home or Education editions only allow you to run Linux containers.
@y
> [!IMPORTANT]
>
> To run [Windows containers](#windows-containers), you need Windows 10 or Windows 11 Professional or Enterprise edition.
> Windows Home or Education editions only allow you to run Linux containers.
@z

@x
{{< /tab >}}
{{< tab name="Hyper-V backend, x86_64" >}}
@y
{{< /tab >}}
{{< tab name="Hyper-V backend, x86_64" >}}
@z

@x
- Windows 10 64-bit: Enterprise, Pro, or Education version 22H2 (build 19045).
- Windows 11 64-bit: Enterprise, Pro, or Education version 23H2 (build 22631) or higher.
- The Windows Server service (LanmanServer) must be enabled and its start mode set to **Automatic**.
- Turn on Hyper-V and Containers Windows features.
- The following hardware prerequisites are required to successfully run Client
  Hyper-V on Windows 10:
@y
- Windows 10 64-bit: Enterprise, Pro, or Education version 22H2 (build 19045).
- Windows 11 64-bit: Enterprise, Pro, or Education version 23H2 (build 22631) or higher.
- The Windows Server service (LanmanServer) must be enabled and its start mode set to **Automatic**.
- Turn on Hyper-V and Containers Windows features.
- The following hardware prerequisites are required to successfully run Client
  Hyper-V on Windows 10:
@z

@x
  - 64 bit processor with [Second Level Address Translation (SLAT)](https://en.wikipedia.org/wiki/Second_Level_Address_Translation)
  - 8GB system RAM
  - Turn on BIOS/UEFI-level hardware virtualization support in the
    BIOS/UEFI settings. For more information, see
    [Virtualization](/manuals/desktop/troubleshoot-and-support/troubleshoot/topics.md#virtualization).
@y
  - 64 bit processor with [Second Level Address Translation (SLAT)](https://en.wikipedia.org/wiki/Second_Level_Address_Translation)
  - 8GB system RAM
  - Turn on BIOS/UEFI-level hardware virtualization support in the
    BIOS/UEFI settings. For more information, see
    [Virtualization](/manuals/desktop/troubleshoot-and-support/troubleshoot/topics.md#virtualization).
@z

@x
> [!NOTE]
>
> Docker only supports Docker Desktop on Windows for those versions of Windows that are still within [Microsoft’s servicing timeline](https://support.microsoft.com/en-us/help/13853/windows-lifecycle-fact-sheet). Docker Desktop is not supported on server versions of Windows, such as Windows Server 2019 or Windows Server 2022. For more information on how to run containers on Windows Server, see [Microsoft's official documentation](https://learn.microsoft.com/virtualization/windowscontainers/quick-start/set-up-environment).
@y
> [!NOTE]
>
> Docker only supports Docker Desktop on Windows for those versions of Windows that are still within [Microsoft’s servicing timeline](https://support.microsoft.com/en-us/help/13853/windows-lifecycle-fact-sheet). Docker Desktop is not supported on server versions of Windows, such as Windows Server 2019 or Windows Server 2022. For more information on how to run containers on Windows Server, see [Microsoft's official documentation](https://learn.microsoft.com/virtualization/windowscontainers/quick-start/set-up-environment).
@z

@x
> [!IMPORTANT]
>
> To run [Windows containers](#windows-containers), you need Windows 10 or Windows 11 Professional or Enterprise edition.
> Windows Home or Education editions only allow you to run Linux containers.
@y
> [!IMPORTANT]
>
> To run [Windows containers](#windows-containers), you need Windows 10 or Windows 11 Professional or Enterprise edition.
> Windows Home or Education editions only allow you to run Linux containers.
@z

@x
{{< /tab >}}
{{< tab name="Docker VMM backend, x86_64" >}}
@y
{{< /tab >}}
{{< tab name="Docker VMM backend, x86_64" >}}
@z

@x
- The same Windows versions as the WSL 2 backend.
- The **Windows Hypervisor Platform** and **Virtual Machine Platform** Windows
  features turned on. The all-users installer turns them on for you, and might
  ask you to restart Windows. A per-user installation can't turn on Windows
  Hypervisor Platform, so an administrator must turn it on first.
- Hardware virtualization enabled in BIOS/UEFI. Inside a virtual machine, the
  host must expose nested virtualization.
- Docker VMM doesn't require the Hyper-V feature, and isn't supported on Arm. On
  Arm, the installer uses WSL 2 instead.
@y
- The same Windows versions as the WSL 2 backend.
- The **Windows Hypervisor Platform** and **Virtual Machine Platform** Windows
  features turned on. The all-users installer turns them on for you, and might
  ask you to restart Windows. A per-user installation can't turn on Windows
  Hypervisor Platform, so an administrator must turn it on first.
- Hardware virtualization enabled in BIOS/UEFI. Inside a virtual machine, the
  host must expose nested virtualization.
- Docker VMM doesn't require the Hyper-V feature, and isn't supported on Arm. On
  Arm, the installer uses WSL 2 instead.
@z

@x
For more information, see [Virtual Machine Manager](/manuals/desktop/features/vmm/_index.md).
@y
For more information, see [Virtual Machine Manager](/manuals/desktop/features/vmm/_index.md).
@z

@x
{{< /tab >}}
{{< tab name="WSL 2 backend, Arm (Early Access)" >}}
@y
{{< /tab >}}
{{< tab name="WSL 2 backend, Arm (Early Access)" >}}
@z

@x
- WSL version 2.1.5 or later. To check your version, see [WSL: Verification and setup](#wsl-verification-and-setup)
- Windows 10 64-bit: Enterprise, Pro, or Education version 22H2 (build 19045).
- Windows 11 64-bit: Enterprise, Pro, or Education version 23H2 (build 22631) or higher.
- The Windows Server service (LanmanServer) must be enabled and its start mode set to **Automatic**.
- Turn on the WSL 2 feature on Windows. For detailed instructions, refer to the
  [Microsoft documentation](https://docs.microsoft.com/en-us/windows/wsl/install-win10).
- The following hardware prerequisites are required to successfully run
  WSL 2 on Windows 10 or Windows 11:
  - 64-bit processor with [Second Level Address Translation (SLAT)](https://en.wikipedia.org/wiki/Second_Level_Address_Translation)
  - 8GB system RAM
  - Enable hardware virtualization in BIOS/UEFI. For more information, see
    [Virtualization](/manuals/desktop/troubleshoot-and-support/troubleshoot/topics.md#virtualization).
@y
- WSL version 2.1.5 or later. To check your version, see [WSL: Verification and setup](#wsl-verification-and-setup)
- Windows 10 64-bit: Enterprise, Pro, or Education version 22H2 (build 19045).
- Windows 11 64-bit: Enterprise, Pro, or Education version 23H2 (build 22631) or higher.
- The Windows Server service (LanmanServer) must be enabled and its start mode set to **Automatic**.
- Turn on the WSL 2 feature on Windows. For detailed instructions, refer to the
  [Microsoft documentation](https://docs.microsoft.com/en-us/windows/wsl/install-win10).
- The following hardware prerequisites are required to successfully run
  WSL 2 on Windows 10 or Windows 11:
  - 64-bit processor with [Second Level Address Translation (SLAT)](https://en.wikipedia.org/wiki/Second_Level_Address_Translation)
  - 8GB system RAM
  - Enable hardware virtualization in BIOS/UEFI. For more information, see
    [Virtualization](/manuals/desktop/troubleshoot-and-support/troubleshoot/topics.md#virtualization).
@z

@x
> [!IMPORTANT]
>
> Windows containers are not supported.
@y
> [!IMPORTANT]
>
> Windows containers are not supported.
@z

@x
{{< /tab >}}
{{< /tabs >}}
@y
{{< /tab >}}
{{< /tabs >}}
@z

@x
Containers and images created with Docker Desktop are shared between all
user accounts on machines where it is installed. This is because all Windows
accounts use the same VM to build and run containers. Note that it is not possible to share containers and images between user accounts when using the Docker Desktop WSL 2 backend.
@y
Containers and images created with Docker Desktop are shared between all
user accounts on machines where it is installed. This is because all Windows
accounts use the same VM to build and run containers. Note that it is not possible to share containers and images between user accounts when using the Docker Desktop WSL 2 backend.
@z

@x
Running Docker Desktop inside a VMware ESXi or Azure VM is supported for Docker Business customers.
It requires enabling nested virtualization on the hypervisor first.
For more information, see [Running Docker Desktop in a VM or VDI environment](/manuals/desktop/setup/vm-vdi.md).
@y
Running Docker Desktop inside a VMware ESXi or Azure VM is supported for Docker Business customers.
It requires enabling nested virtualization on the hypervisor first.
For more information, see [Running Docker Desktop in a VM or VDI environment](/manuals/desktop/setup/vm-vdi.md).
@z

@x
## Install Docker Desktop on Windows
@y
## Install Docker Desktop on Windows
@z

@x
## Installation modes
@y
## Installation modes
@z

@x
Docker Desktop supports two installation modes, per-user and all users. Per-user installation is recommended for most users and is selected by default in the installer. It does not require administrator privileges to install or update, and the WSL 2 backend it uses covers the needs of the vast majority of Docker Desktop users.
@y
Docker Desktop supports two installation modes, per-user and all users. Per-user installation is recommended for most users and is selected by default in the installer. It does not require administrator privileges to install or update, and the WSL 2 backend it uses covers the needs of the vast majority of Docker Desktop users.
@z

@x
| | Per-user (recommended) | All users |
|---|---|---|
| Install location | `%LOCALAPPDATA%\Programs\DockerDesktop` | `C:\Program Files\Docker\Docker` |
| Registry keys | Current User (HKCU) | Local Machine (HKLM) |
| Admin rights to install | Not required | Required |
| Admin rights to update | Not required | Required |
| Linux containers backend | WSL 2 or Docker VMM | WSL 2, Hyper-V, or Docker VMM |
| Windows containers | Not supported | Supported |
| Security | Smaller attack surface; no privileged system service installed | Requires privileged system service; broader access to host resources |
@y
| | Per-user (recommended) | All users |
|---|---|---|
| Install location | `%LOCALAPPDATA%\Programs\DockerDesktop` | `C:\Program Files\Docker\Docker` |
| Registry keys | Current User (HKCU) | Local Machine (HKLM) |
| Admin rights to install | Not required | Required |
| Admin rights to update | Not required | Required |
| Linux containers backend | WSL 2 or Docker VMM | WSL 2, Hyper-V, or Docker VMM |
| Windows containers | Not supported | Supported |
| Security | Smaller attack surface; no privileged system service installed | Requires privileged system service; broader access to host resources |
@z

@x
For more information, see [Understand permission requirements for Windows](./windows-permission-requirements.md).
@y
For more information, see [Understand permission requirements for Windows](./windows-permission-requirements.md).
@z

@x
### Install interactively
@y
### 対話的なインストール {#install-interactively}
@z

@x
1. Download the installer using the download button at the top of the page, or from the [release notes](/manuals/desktop/release-notes.md).
@y
1. ページ最上部にあるダウンロードボタンをクリックしてインストーラーをダウンロードするか、あるいは [リリースノート](/manuals/desktop/release-notes.md) ページからダウンロードします。
@z

@x
1. Double-click `Docker Desktop Installer.exe` to run the installer. The installer will ask which installation mode you prefer. Choosing per-user installs to `%LOCALAPPDATA%\Programs\DockerDesktop` and requires no administrator privileges. Choosing all users will prompt for elevation.
@y
1. `Docker Desktop Installer.exe` をダブルクリックしてインストーラーを起動します。
   インストールにおいては、どのインストールモードを選ぶかが問われます。
   個別ユーザー向けのインストールを選ぶと `%LOCALAPPDATA%\Programs\DockerDesktop` にインストールされるので、管理者権限を必要としません。
   全ユーザー向けを選んだ場合は、管理者権限となるための画面が表示されます。
@z

@x
   > [!NOTE]
   >
   >If you want to switch installation mode at a later date, you need to uninstall and reinstall Docker Desktop.
@y
   > [!NOTE]
   >
   > 後々インストールモードを切り替えたいと思った場合は、Docker Desktop を一度アンインストールしてから再インストールする必要があります。
@z

@x
1. When prompted, select your backend on the **Configuration page**: **Use WSL 2 instead of Hyper-V** for WSL 2, or leave it unselected for Hyper-V. You can switch to Docker VMM after installation from **Settings** > **General**.
@y
1. プロンプト画面が表示されたら、**Configuration** ページから目的とするバックエンドを選んでください。WSL 2 を選ぶ場合は **Use WSL 2 instead of Hyper-V** (Hyper-V の代わりに WSL 2 を利用) を選んでください。Hyper-V を選ぶ場合は、何も選択せずそのままにしておいてください。インストール後であっても Docker VMM を切り替えたい場合は、**Settings** > **General** から行うことができます。
@z

@x
    With version 4.97 and later, the **Configuration** page lists the backends as options. Per-user installation offers WSL 2 and Docker VMM. All-users installation offers WSL 2, Hyper-V, and Docker VMM.
@y
    With version 4.97 and later, the **Configuration** page lists the backends as options. Per-user installation offers WSL 2 and Docker VMM. All-users installation offers WSL 2, Hyper-V, and Docker VMM.
@z

@x
    On systems that support only one backend, Docker Desktop automatically selects the available option.
@y
    バックエンドを一つしかサポートしないシステムでは、Docker Desktop が利用可能なオプションを自動的に選択します。
@z

@x
1. Follow the instructions on the installation wizard to authorize the installer and proceed with the installation.
@y
1. インストールウィザードの手順に従ってインストーラーを承認して、インストールを完了させます。
@z

@x
1. When the installation is successful, select **Close** to complete the installation process.
@y
1. インストールが正常に行われたら **Close** をクリックして作業を終了します。
@z

@x
1. [Start Docker Desktop](#start-docker-desktop).
@y
1. [Docker Desktop の起動](#start-docker-desktop) を行います。
@z

@x
### Install from the command line
@y
### コマンドラインからのインストール {#install-from-the-command-line}
@z

@x
After downloading `Docker Desktop Installer.exe`, run the following command in a terminal to install Docker Desktop to `%LOCALAPPDATA%\Programs\DockerDesktop`.
@y
`Docker Desktop Installer.exe` をダウンロードしたら、端末から以下のコマンドを実行して Docker Desktop を `%LOCALAPPDATA%\Programs\DockerDesktop` にインストールします。
@z

@x
For per-user installation, run:
@y
個別ユーザー向けのインストールは以下のようにします。
@z

% snip command...

@x
To install for all users on the machine (requires administrator privileges):
@y
全ユーザー向けのインストールは以下のようにします (管理者権限が必要です)。
@z

% snip command...

@x
If you're using PowerShell you should run it as:
@y
PowerShell を利用している場合は以下を実行します。
@z

% snip command...

@x
If using the Windows Command Prompt:
@y
Windows コマンドプロンプトの利用時は以下を実行します。
@z

@x within code
# Per-user installation (no admin required)
@y
# Per-user installation (no admin required)
@z
@x
# All-users installation (run as administrator)
@y
# All-users installation (run as administrator)
@z

@x
If using all-users installation and your administrator account is different to your user account, you must add the user to the **docker-users** group to access features that require higher privileges, such as creating and managing the Hyper-V VM, or using Windows containers:
@y
全ユーザー向けインストールにあたって、管理者ユーザーアカウントと操作ユーザーアカウントが異なる場合は、その操作ユーザーを **docker-users** グループに追加する必要があります。
そうすることによって、より厳しい権限を必要とする、たとえば Hyper-VM の生成管理や Windows コンテナーの生成などを行うことができるようになります。
@z

% snip command...

@x
> [!WARNING]
>
> Membership in `docker-users` grants access to the Docker daemon socket, which is equivalent to granting administrative privileges on the host. Only add users who require access to Windows containers or Hyper-V VM management. For Linux containers using the WSL 2 backend, this group membership is not required. See [Protect the Docker daemon socket](/manuals/engine/security/protect-access.md) for more information.
@y
> [!WARNING]
>
> Membership in `docker-users` grants access to the Docker daemon socket, which is equivalent to granting administrative privileges on the host. Only add users who require access to Windows containers or Hyper-V VM management. For Linux containers using the WSL 2 backend, this group membership is not required. See [Protect the Docker daemon socket](/manuals/engine/security/protect-access.md) for more information.
@z

@x
If you're deploying via MDM (such as Intune) and the `docker-users` group isn't populated automatically, see [Why isn't the `docker-users` group populated when the MSI is installed with Intune or another MDM solution?](/manuals/desktop/enterprise/enterprise-deployment/faq.md#why-isnt-the-docker-users-group-populated-when-the-msi-is-installed-with-intune-or-another-mdm-solution).
@y
If you're deploying via MDM (such as Intune) and the `docker-users` group isn't populated automatically, see [Why isn't the `docker-users` group populated when the MSI is installed with Intune or another MDM solution?](/manuals/desktop/enterprise/enterprise-deployment/faq.md#why-isnt-the-docker-users-group-populated-when-the-msi-is-installed-with-intune-or-another-mdm-solution).
@z

@x
See the [Installer flags](#installer-flags) section to see what flags the `install` command accepts.
@y
`install` コマンドがどのようなフラグを受け付けるかについては [インストーラーのフラグ](#installer-flags) の節を参照してください。
@z

@x
> [!NOTE]
>
>If you want to switch installation mode at a later date, you need to uninstall and reinstall Docker Desktop.
@y
> [!NOTE]
>
> 後々インストールモードを切り替えたいと思った場合は、Docker Desktop を一度アンインストールしてから再インストールする必要があります。
@z

@x
## Start Docker Desktop
@y
## Docker Desktop の起動 {#start-docker-desktop}
@z

@x
Docker Desktop does not start automatically after installation. To start Docker Desktop:
@y
インストール直後の Docker Desktop は、自動的には起動されません。
Docker Desktop を起動するには、以下を実行します。
@z

@x
1. Search for Docker, and select **Docker Desktop** in the search results.
@y
1. Docker を検索し、検索結果の中から **Docker Desktop** を選択します。
@z

@x
2. The Docker menu displays the Docker Subscription Service Agreement.
@y
2. Docker メニューには、Docker Subscription Service Agreement（サブスクリプションサービス契約）画面が表示されます。
@z

@x
   {{% include "desktop-license-update.md" %}}
@y
   {{% include "desktop-license-update.md" %}}
@z

@x
3. Select **Accept** to continue. Docker Desktop starts after you accept the terms.
@y
3. **Accept** を選びます。
   契約条項を受け入れれば Docker Desktop が起動します。
@z

@x
   Note that Docker Desktop won't run if you do not agree to the terms. You can choose to accept the terms at a later date by opening Docker Desktop.
@y
   契約条項への同意がなければ Docker Desktop を起動させることはできません。
   後日 Docker Desktop を開いたときに、改めて契約条項に同意することができます。
@z

@x
   For more information, see [Docker Desktop Subscription Service Agreement](https://www.docker.com/legal/docker-subscription-service-agreement/). It is recommended that you read the [FAQs](https://www.docker.com/pricing/faq).
@y
   詳しくは [Docker Desktop サブスクリプションサービス契約](https://www.docker.com/legal/docker-subscription-service-agreement/) を参照してください。
   [FAQ](https://www.docker.com/pricing/faq) を読むこともお勧めします。
@z

@x
> [!TIP]
>
> As an IT administrator, you can use endpoint management (MDM) software to identify the number of Docker Desktop instances and their versions within your environment. This can provide accurate license reporting, help ensure your machines use the latest version of Docker Desktop, and enable you to [enforce sign-in](/manuals/desktop/enterprise/enforce-sign-in/_index.md).
> - [Intune](https://learn.microsoft.com/en-us/mem/intune/apps/app-discovered-apps)
> - [Jamf](https://docs.jamf.com/10.25.0/jamf-pro/administrator-guide/Application_Usage.html)
> - [Kandji](https://support.kandji.io/support/solutions/articles/72000559793-view-a-device-application-list)
> - [Kolide](https://www.kolide.com/features/device-inventory/properties/mac-apps)
> - [Workspace One](https://blogs.vmware.com/euc/2022/11/how-to-use-workspace-one-intelligence-to-manage-app-licenses-and-reduce-costs.html)
@y
> [!TIP]
>
> IT 管理者としては、エンドポイント管理 (MDM) ソフトウェアを使えば、環境内の Docker Desktop インスタンスとそのバージョンを識別できるようになります。
> この機能によって正確なライセンス情報を得ることができ、Docker Desktop の最新バージョンを常に利用できるようになります。
> また [強制的なサインイン](manuals/desktop/enterprise/enforce-sign-in/_index.md) の機能もあります。
> - [Intune](https://learn.microsoft.com/en-us/mem/intune/apps/app-discovered-apps)
> - [Jamf](https://docs.jamf.com/10.25.0/jamf-pro/administrator-guide/Application_Usage.html)
> - [Kandji](https://support.kandji.io/support/solutions/articles/72000559793-view-a-device-application-list)
> - [Kolide](https://www.kolide.com/features/device-inventory/properties/mac-apps)
> - [Workspace One](https://blogs.vmware.com/euc/2022/11/how-to-use-workspace-one-intelligence-to-manage-app-licenses-and-reduce-costs.html)
@z

@x
## Advanced system configuration and installation options
@y
## Advanced system configuration and installation options
@z

@x
### WSL: Verification and setup
@y
### WSL: Verification and setup
@z

@x
If you have chosen to use WSL, first verify that your installed version meets system requirements by running the following command in your terminal:
@y
If you have chosen to use WSL, first verify that your installed version meets system requirements by running the following command in your terminal:
@z

% snip command...

@x
If version details do not appear, you are likely using the inbox version of WSL. This version does not support modern capabilities and must be updated.
@y
If version details do not appear, you are likely using the inbox version of WSL. This version does not support modern capabilities and must be updated.
@z

@x
You can update or install WSL using one of the following methods:
@y
You can update or install WSL using one of the following methods:
@z

@x
#### Option 1: Install or update WSL via the terminal
@y
#### Option 1: Install or update WSL via the terminal
@z

@x
1. Open PowerShell or Windows Command Prompt in administrator mode.
2. Run either the install or update command. You may be prompted to restart your machine. For more information, refer to [Install WSL](https://learn.microsoft.com/en-us/windows/wsl/install).
@y
1. Open PowerShell or Windows Command Prompt in administrator mode.
2. Run either the install or update command. You may be prompted to restart your machine. For more information, refer to [Install WSL](https://learn.microsoft.com/en-us/windows/wsl/install).
@z

% snip command...

@x
#### Option 2: Install WSL via the MSI package
@y
#### Option 2: Install WSL via the MSI package
@z

@x
If Microsoft Store access is blocked due to security policies:
1. Go to the official [WSL GitHub Releases page](https://github.com/microsoft/WSL/releases).
2. Download the `.msi` installer from the latest stable release (under the Assets drop-down).
3. Run the downloaded installer and follow the setup instructions.
@y
If Microsoft Store access is blocked due to security policies:
1. Go to the official [WSL GitHub Releases page](https://github.com/microsoft/WSL/releases).
2. Download the `.msi` installer from the latest stable release (under the Assets drop-down).
3. Run the downloaded installer and follow the setup instructions.
@z

@x
### Installer flags
@y
### インストーラーのフラグ {#installer-flags}
@z

@x
> [!NOTE]
>
> If you're using PowerShell, you need to use the `ArgumentList` parameter before any flags. 
> For example:
@y
> [!NOTE]
>
> If you're using PowerShell, you need to use the `ArgumentList` parameter before any flags. 
> For example:
@z

% snip command...

@x
#### Installation behavior
@y
#### インストール動作 {#installation-behavior}
@z

@x
- `--user`: Installs Docker Desktop in per-user mode, to `%LOCALAPPDATA%\Programs\DockerDesktop`. No administrator privileges are required. This is the recommended mode for most users. See [Installation modes](#installation-modes).
- `--quiet`: Suppresses information output when running the installer 
- `--accept-license`: Accepts the [Docker Subscription Service Agreement](https://www.docker.com/legal/docker-subscription-service-agreement) now, rather than requiring it to be accepted when the application is first run
- `--installation-dir=<path>`: Changes the default installation location (`C:\Program Files\Docker\Docker`)
- `--backend=<backend name>`: Selects the default backend to use for Docker Desktop: `wsl-2` (default), `hyper-v`, `windows`, or `docker-vmm` (x86_64 only). With version 4.97 and later, `docker-vmm` can be combined with the `--user` flag. `hyper-v` and `windows` can't be combined with `--user`.
- `--always-run-service`: After installation completes, starts `com.docker.service` and sets the service startup type to Automatic. This circumvents the need for administrator privileges, which are otherwise necessary to start `com.docker.service`. `com.docker.service` is required by Windows containers and Hyper-V backend.
- `--disable-analytics`: Prevents the installer from sending anonymous usage data. Available with Docker Desktop 4.103 and later.
@y
- `--user`: Docker Desktop を個別ユーザーモードで `%LOCALAPPDATA%\Programs\DockerDesktop` にインストールします。この場合は管理者権限を必要としません。たいていはこのモードが推奨されます。詳しくは [インストールモード](#installation-modes) を参照してください。
- `--quiet`: インストーラーの起動時に情報出力を省略します。
- `--accept-license`: [Docker サブスクリプションサービス契約](https://www.docker.com/legal/docker-subscription-service-agreement) をここで受け入れます。これを行わない場合は、アプリケーションの初回起動時に行うことになります。
- `--installation-dir=<パス>`: デフォルトのインストール先 (`C:\Program Files\Docker\Docker`) を変更します。
- `--backend=<バックエンド名>`: Docker Desktop が利用するデフォルトのバックエンドを指定します。
  `wsl-2` (デフォルト)、`hyper-v`、`windows`、`docker-vmm` (x86_64 のみ) のいずれか。
  バージョン 4.97 またはそれ以降の場合、`docker-vmm` は `--user` フラグと併用できます。
  また `hyper-v` と `windows` は `--user` フラグと併用できます。
- `--always-run-service`: インストール完了後に `com.docker.service` を起動し、このサービスの起動タイプを Automatic (自動) に設定します。
  これによって管理者権限がなくても稼働できるようになります。
  これがなかった場合 `com.docker.service` の起動には管理者権限が必要です。
  `com.docker.service` は Windows コンテナーと Hyper-V バックエンドのために必要となります。
- `--disable-analytics`: Prevents the installer from sending anonymous usage data. Available with Docker Desktop 4.103 and later.
@z

@x
#### Security and access control
@y
#### セキュリティとアクセス制御 {#security-and-access-control}
@z

@x
- `--allowed-org=<org namespace>`: Requires the user to sign in and be a member of the specified Docker Hub [organization namespace](/manuals/accounts/organization/setup/_index.md#names-versus-namespaces) when running the application. Use the namespace, not the organization display name. For configuration details, see [Configure sign-in enforcement](/manuals/desktop/enterprise/enforce-sign-in/methods.md).
- `--admin-settings`: Automatically creates an `admin-settings.json` file which is used by admins to control certain Docker Desktop settings on client machines within their organization. For more information, see [Settings Management](/manuals/desktop/enterprise/hardened-desktop/settings-management/_index.md).
  - It must be used together with the `--allowed-org=<org namespace>` flag.
  - For example: `--allowed-org=<org namespace> --admin-settings="{'configurationFileVersion': 2, 'enhancedContainerIsolation': {'value': true, 'locked': false}}"`
- `--no-windows-containers`: Disables the Windows containers integration. This can improve security.  Can't be combined with `--backend=windows`. For more information, see [Windows containers](/manuals/desktop/setup/install/windows-permission-requirements.md#windows-containers).
@y
- `--allowed-org=<組織の名前空間>`: アプリケーションの実行にあたっては、ユーザーがサインインしていること、そして指定された Docker Hub の [組織の名前空間](manuals/accounts/organization/setup/_index.md#names-versus-namespaces) であることを要求します。
  ここにおいては組織の表示名ではなく名前空間を用います。
  設定の詳細については [Configure sign-in enforcement](/manuals/desktop/enterprise/enforce-sign-in/methods.md) を参照してください。
- `--admin-settings`: admin が利用する `admin-settings.json` ファイルを自動生成します。
  これは組織内にあるクライアントマシン上の Docker Desktop における特定設定項目を制御するものです。
  詳しくは [設定管理](/manuals/desktop/enterprise/hardened-desktop/settings-management/_index.md) を参照してください。
  - これは `--allowed-org=<組織の名前空間>` フラグとともに用いなければなりません。
  - たとえば以下のとおりです。
    `--allowed-org=<組織の名前空間> --admin-settings="{'configurationFileVersion': 2, 'enhancedContainerIsolation': {'value': true, 'locked': false}}"`
- `--no-windows-containers`: Windows コンテナー統合機能を無効にします。
  これによってセキュリティを向上させます。
  これは `--backend=windows` と同時に指定することはできません。
  詳しくは [Windows コンテナー](/manuals/desktop/setup/install/windows-permission-requirements.md#windows-containers) を参照してください。
@z

@x
#### Proxy configuration
@y
#### プロキシー設定 {#proxy-configuration}
@z

@x
- `--proxy-http-mode=<mode>`: Sets the HTTP Proxy mode, `system` (default) or `manual`
- `--override-proxy-http=<URL>`: Sets the URL of the HTTP proxy that must be used for outgoing HTTP requests, requires `--proxy-http-mode` to be `manual`
- `--override-proxy-https=<URL>`: Sets the URL of the HTTP proxy that must be used for outgoing HTTPS requests, requires `--proxy-http-mode` to be `manual`
- `--override-proxy-exclude=<hosts/domains>`: Bypasses proxy settings for the hosts and domains. Uses a comma-separated list.
- `--proxy-enable-kerberosntlm`: Enables Kerberos and NTLM proxy authentication. If you are enabling this, ensure your proxy server is properly configured for Kerberos/NTLM authentication. Available with Docker Desktop 4.32 and later.
- `--override-proxy-pac=<PAC file URL>`: Sets the PAC file URL. This setting takes effect only when using `manual` proxy mode.
- `--override-proxy-embedded-pac=<PAC script>`: Specifies an embedded PAC (Proxy Auto-Config) script. This setting takes effect only when using `manual` proxy mode and has precedence over the `--override-proxy-pac` flag.
@y
- `--proxy-http-mode=<mode>`: HTTP プロキシーモードを設定します。`system` (デフォルト) または `manual` です。
- `--override-proxy-http=<URL>`: HTTP リクエストに対して用いられる HTTP プロキシーの URL を設定します。
  `--proxy-http-mode` を `manual` に設定しておく必要があります。
- `--override-proxy-https=<URL>`: HTTPS リクエストに対して用いられる HTTP プロキシーの URL を設定します。
  `--proxy-http-mode` を `manual` に設定しておく必要があります。
- `--override-proxy-exclude=<hosts/domains>`: ホストとドメインに対するプロキシー設定をバイパスします。
  カンマ区切りのリストとして指定します。
- `--proxy-enable-kerberosntlm`: Kerberos と NTLM プロキシー認証を有効にします。
  これを有効にすると Kerberos/NTLM 認証への設定がプロキシーサーバーに対して適切に設定されます。
  Docker Desktop 4.32 またはそれ以降において利用可能です。
- `--override-proxy-pac=<PAC file URL>`: Sets the PAC file URL. This setting takes effect only when using `manual` proxy mode.
- `--override-proxy-embedded-pac=<PAC script>`: Specifies an embedded PAC (Proxy Auto-Config) script. This setting takes effect only when using `manual` proxy mode and has precedence over the `--override-proxy-pac` flag.
@z

@x
##### Example of specifying PAC file
@y
##### PAC ファイルの設定例 {#example-of-specifying-pac-file}
@z

% snip command...

@x
##### Example of specifying PAC script
@y
##### PAC スクリプトの設定例 {#example-of-specifying-pac-script}
@z

% snip command...

@x
#### Data root and disk location
@y
#### Data root and disk location
@z

@x
- `--hyper-v-default-data-root=<path>`: Specifies the default location for the Hyper-V VM disk. 
- `--windows-containers-default-data-root=<path>`: Specifies the default location for the Windows containers.
- `--wsl-default-data-root=<path>`: Specifies the default location for the WSL distribution disk.
@y
- `--hyper-v-default-data-root=<パス>`: Hyper-V VM ディスクのデフォルトパスを指定します。
- `--windows-containers-default-data-root=<パス>`: Windows コンテナーのデフォルトパスを指定します。
- `--wsl-default-data-root=<path>`: WSL 配布ディスクのデフォルトパスを指定します。
@z

@x
### Administrator privileges
@y
### 管理者権限 {#administrator-privileges}
@z

@x
In per-user mode, Docker Desktop can be installed and updated without administrator privileges. Some settings still require elevation and are marked **Requires password** in the Settings UI. Enabling WSL 2 for the first time also requires administrator privileges, but this is a one-time, per-machine operation.
@y
In per-user mode, Docker Desktop can be installed and updated without administrator privileges. Some settings still require elevation and are marked **Requires password** in the Settings UI. Enabling WSL 2 for the first time also requires administrator privileges, but this is a one-time, per-machine operation.
@z

@x
In all-users mode, installing Docker Desktop requires administrator privileges. However, once installed, it can be used without administrative access. Some actions, though, still need elevated permissions. See [Understand permission requirements for Windows](./windows-permission-requirements.md) for more detail.
@y
In all-users mode, installing Docker Desktop requires administrator privileges. However, once installed, it can be used without administrative access. Some actions, though, still need elevated permissions. See [Understand permission requirements for Windows](./windows-permission-requirements.md) for more detail.
@z

@x
See the [FAQs](/manuals/desktop/troubleshoot-and-support/faqs/general.md#how-do-i-run-docker-desktop-without-administrator-privileges) on how to install and run Docker Desktop without needing administrator privileges.
@y
See the [FAQs](/manuals/desktop/troubleshoot-and-support/faqs/general.md#how-do-i-run-docker-desktop-without-administrator-privileges) on how to install and run Docker Desktop without needing administrator privileges.
@z

@x
If you're an IT admin and your users do not have administrator rights and plan to perform operations that require elevated privileges, be sure to install Docker Desktop using the `--always-run-service` installer flag. This ensures those actions can still be executed without prompting for User Account Control (UAC) elevation. See [Installer Flags](#installer-flags) for more detail.
@y
If you're an IT admin and your users do not have administrator rights and plan to perform operations that require elevated privileges, be sure to install Docker Desktop using the `--always-run-service` installer flag. This ensures those actions can still be executed without prompting for User Account Control (UAC) elevation. See [Installer Flags](#installer-flags) for more detail.
@z

@x
### Windows containers
@y
### Windows containers
@z

@x
> [!NOTE]
>
> Windows containers are only supported in all-users installation mode. They are not available when Docker Desktop is installed per-user.
@y
> [!NOTE]
>
> Windows コンテナーは全ユーザー向けインストールモードにおいてのみサポートされます。
> Docker Desktop を個別ユーザー向けにインストールしている場合は利用することはできません。
@z

@x
From the Docker Desktop menu, you can toggle which daemon (Linux or Windows)
the Docker CLI talks to. Select **Switch to Windows containers** to use Windows
containers, or select **Switch to Linux containers** to use Linux containers
(the default).
@y
From the Docker Desktop menu, you can toggle which daemon (Linux or Windows)
the Docker CLI talks to. Select **Switch to Windows containers** to use Windows
containers, or select **Switch to Linux containers** to use Linux containers
(the default).
@z

@x
For more information on Windows containers, refer to the following documentation:
@y
For more information on Windows containers, refer to the following documentation:
@z

@x
- Microsoft documentation on [Windows containers](https://docs.microsoft.com/en-us/virtualization/windowscontainers/about/index).
@y
- Microsoft documentation on [Windows containers](https://docs.microsoft.com/en-us/virtualization/windowscontainers/about/index).
@z

@x
- [Build and Run Your First Windows Server Container (Blog Post)](https://www.docker.com/blog/build-your-first-docker-windows-server-container/)
  gives a quick tour of how to build and run native Docker Windows containers on Windows 10 and Windows Server 2016 evaluation releases.
@y
- [Build and Run Your First Windows Server Container (Blog Post)](https://www.docker.com/blog/build-your-first-docker-windows-server-container/)
  gives a quick tour of how to build and run native Docker Windows containers on Windows 10 and Windows Server 2016 evaluation releases.
@z

@x
- [Getting Started with Windows Containers (Lab)](https://github.com/docker/labs/blob/master/windows/windows-containers/README.md)
  shows you how to use the [MusicStore](https://github.com/aspnet/MusicStore/)
  application with Windows containers. The MusicStore is a standard .NET application and,
  [forked here to use containers](https://github.com/friism/MusicStore), is a good example of a multi-container application.
@y
- [Getting Started with Windows Containers (Lab)](https://github.com/docker/labs/blob/master/windows/windows-containers/README.md)
  shows you how to use the [MusicStore](https://github.com/aspnet/MusicStore/)
  application with Windows containers. The MusicStore is a standard .NET application and,
  [forked here to use containers](https://github.com/friism/MusicStore), is a good example of a multi-container application.
@z

@x
- To understand how to connect to Windows containers from the local host, see
  [I want to connect to a container from Windows](/manuals/desktop/features/networking.md#i-want-to-connect-to-a-container-from-the-host)
@y
- To understand how to connect to Windows containers from the local host, see
  [I want to connect to a container from Windows](/manuals/desktop/features/networking.md#i-want-to-connect-to-a-container-from-the-host)
@z

@x
> [!NOTE]
>
> When you switch to Windows containers, **Settings** only shows those tabs that are active and apply to your Windows containers.
@y
> [!NOTE]
>
> When you switch to Windows containers, **Settings** only shows those tabs that are active and apply to your Windows containers.
@z

@x
If you set proxies or daemon configuration in Windows containers mode, these
apply only on Windows containers. If you switch back to Linux containers,
proxies and daemon configurations return to what you had set for Linux
containers. Your Windows container settings are retained and become available
again when you switch back.
@y
If you set proxies or daemon configuration in Windows containers mode, these
apply only on Windows containers. If you switch back to Linux containers,
proxies and daemon configurations return to what you had set for Linux
containers. Your Windows container settings are retained and become available
again when you switch back.
@z

@x
## Where to go next
@y
## 次に読むものは {#where-to-go-next}
@z

@x
- Explore [Docker's subscriptions](https://www.docker.com/pricing?ref=Docs&refAction=DocsDesktopWindowsInstall) to see what Docker can offer you.
- [Build and share a containerized application](https://docs.docker.com/learn/paths/get-started-with-docker-containers/).
- [Explore Docker Desktop](/manuals/desktop/use-desktop/_index.md) and all its features.
- [Troubleshooting](/manuals/desktop/troubleshoot-and-support/troubleshoot/_index.md) describes common problems, workarounds, and
  how to get support.
- [FAQs](/manuals/desktop/troubleshoot-and-support/faqs/general.md) provide answers to frequently asked questions.
- [Release notes](/manuals/desktop/release-notes.md) lists component updates, new features, and improvements associated with Docker Desktop releases.
- [Back up and restore data](/manuals/desktop/settings-and-maintenance/backup-and-restore.md) provides instructions on backing up and restoring data related to Docker.
@y
- Explore [Docker's subscriptions](https://www.docker.com/pricing?ref=Docs&refAction=DocsDesktopWindowsInstall) to see what Docker can offer you.
- [Build and share a containerized application](https://docs.docker.com/learn/paths/get-started-with-docker-containers/).
- [Explore Docker Desktop](/manuals/desktop/use-desktop/_index.md) and all its features.
- [Troubleshooting](/manuals/desktop/troubleshoot-and-support/troubleshoot/_index.md) describes common problems, workarounds, and
  how to get support.
- [FAQs](/manuals/desktop/troubleshoot-and-support/faqs/general.md) provide answers to frequently asked questions.
- [Release notes](/manuals/desktop/release-notes.md) lists component updates, new features, and improvements associated with Docker Desktop releases.
- [Back up and restore data](/manuals/desktop/settings-and-maintenance/backup-and-restore.md) provides instructions on backing up and restoring data related to Docker.
@z
