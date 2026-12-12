%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Install Docker Offload without Docker Desktop
linktitle: Install without Docker Desktop
@y
title: Install Docker Offload without Docker Desktop
linktitle: Install without Docker Desktop
@z

@x
description: Install the Docker Offload CLI plugin on hosts that don't run Docker Desktop, using a package, Homebrew, or a static archive.
keywords: offload, install, cli plugin, docker-offload, apt, rpm, homebrew, brew, standalone, linux, macos, windows
@y
description: Install the Docker Offload CLI plugin on hosts that don't run Docker Desktop, using a package, Homebrew, or a static archive.
keywords: offload, install, cli plugin, docker-offload, apt, rpm, homebrew, brew, standalone, linux, macos, windows
@z

@x
{{< summary-bar feature_name="Docker Offload plugin" >}}
@y
{{< summary-bar feature_name="Docker Offload plugin" >}}
@z

@x
Docker Offload is a Docker CLI plugin, `docker-offload`. Docker Desktop includes
it. On a host without Docker Desktop, such as a Linux server or a CI runner,
install the plugin using a package, Homebrew on macOS, or a static
archive.
@y
Docker Offload is a Docker CLI plugin, `docker-offload`. Docker Desktop includes
it. On a host without Docker Desktop, such as a Linux server or a CI runner,
install the plugin using a package, Homebrew on macOS, or a static
archive.
@z

@x
## Supported platforms
@y
## Supported platforms
@z

@x
Packages are built for `amd64` and `arm64` on:
@y
Packages are built for `amd64` and `arm64` on:
@z

@x
- Debian 12 and 13
- Ubuntu 22.04, 24.04, 26.04, and 26.10
- AlmaLinux 8, 9, and 10
- CentOS Stream 9 and 10
- Fedora 43, 44, and 45
- Oracle Linux 8, 9, and 10
- RHEL 8, 9, and 10
- Rocky Linux 8, 9, and 10
@y
- Debian 12 and 13
- Ubuntu 22.04, 24.04, 26.04, and 26.10
- AlmaLinux 8, 9, and 10
- CentOS Stream 9 and 10
- Fedora 43, 44, and 45
- Oracle Linux 8, 9, and 10
- RHEL 8, 9, and 10
- Rocky Linux 8, 9, and 10
@z

@x
Static archives are available for macOS, Linux, and Windows on `amd64` and
`arm64`.
@y
Static archives are available for macOS, Linux, and Windows on `amd64` and
`arm64`.
@z

@x
## Prerequisites
@y
## Prerequisites
@z

@x
- The Docker CLI. The Debian, Ubuntu, Fedora, and RHEL steps install it with the
  plugin. You don't need Docker Engine on the host, because your containers run
  in the cloud sandbox.
- A Docker account.
- A Docker Agentic Platform subscription. To subscribe, see
  [Signup and billing](/manuals/agentic-platform/signup.md).
@y
- The Docker CLI. The Debian, Ubuntu, Fedora, and RHEL steps install it with the
  plugin. You don't need Docker Engine on the host, because your containers run
  in the cloud sandbox.
- A Docker account.
- A Docker Agentic Platform subscription. To subscribe, see
  [Signup and billing](/manuals/agentic-platform/signup.md).
@z

@x
## Install the plugin
@y
## Install the plugin
@z

@x
{{< tabs >}}
{{< tab name="Debian and Ubuntu" >}}
@y
{{< tabs >}}
{{< tab name="Debian and Ubuntu" >}}
@z

@x
1. Set up Docker's `apt` repository. Follow the repository steps for your
   distribution, then return here:
@y
1. Set up Docker's `apt` repository. Follow the repository steps for your
   distribution, then return here:
@z

@x
   - [Ubuntu](/manuals/engine/install/ubuntu.md#install-using-the-repository)
   - [Debian](/manuals/engine/install/debian.md#install-using-the-repository)
@y
   - [Ubuntu](/manuals/engine/install/ubuntu.md#install-using-the-repository)
   - [Debian](/manuals/engine/install/debian.md#install-using-the-repository)
@z

@x
2. Install the Docker CLI and the Docker Offload plugin:
@y
2. Install the Docker CLI and the Docker Offload plugin:
@z

@x
   ```console
   $ sudo apt-get update
   $ sudo apt-get install docker-ce-cli docker-offload-plugin
   ```
@y
   ```console
   $ sudo apt-get update
   $ sudo apt-get install docker-ce-cli docker-offload-plugin
   ```
@z

@x
{{< /tab >}}
{{< tab name="Fedora and RHEL" >}}
@y
{{< /tab >}}
{{< tab name="Fedora and RHEL" >}}
@z

@x
1. Set up Docker's `rpm` repository. Follow the repository steps for your
   distribution, then return here:
@y
1. Set up Docker's `rpm` repository. Follow the repository steps for your
   distribution, then return here:
@z

@x
   - [Fedora](/manuals/engine/install/fedora.md#set-up-the-repository)
   - [RHEL](/manuals/engine/install/rhel.md#set-up-the-repository)
@y
   - [Fedora](/manuals/engine/install/fedora.md#set-up-the-repository)
   - [RHEL](/manuals/engine/install/rhel.md#set-up-the-repository)
@z

@x
2. Install the Docker CLI and the Docker Offload plugin:
@y
2. Install the Docker CLI and the Docker Offload plugin:
@z

@x
   ```console
   $ sudo dnf install docker-ce-cli docker-offload-plugin
   ```
@y
   ```console
   $ sudo dnf install docker-ce-cli docker-offload-plugin
   ```
@z

@x
   The first time you install from the repository, `dnf` asks you to accept
   Docker's GPG key.
@y
   The first time you install from the repository, `dnf` asks you to accept
   Docker's GPG key.
@z

@x
{{< /tab >}}
{{< tab name="macOS (Homebrew)" >}}
@y
{{< /tab >}}
{{< tab name="macOS (Homebrew)" >}}
@z

@x
Install the Docker Offload plugin from Docker's Homebrew tap:
@y
Install the Docker Offload plugin from Docker's Homebrew tap:
@z

@x
```console
$ brew install docker/tap/offload
```
@y
```console
$ brew install docker/tap/offload
```
@z

@x
The cask links the plugin into `~/.docker/cli-plugins`. If a plugin is already
there, for example from Docker Desktop or a manual install, the cask replaces it
if it's older. If it's newer, the install stops. Delete
`~/.docker/cli-plugins/docker-offload`, then install again.
@y
The cask links the plugin into `~/.docker/cli-plugins`. If a plugin is already
there, for example from Docker Desktop or a manual install, the cask replaces it
if it's older. If it's newer, the install stops. Delete
`~/.docker/cli-plugins/docker-offload`, then install again.
@z

@x
> [!NOTE]
>
> If `DOCKER_CONFIG` is set, Docker doesn't look in `~/.docker/cli-plugins`.
> Run `brew info --cask offload` and follow its caveats to link the
> plugin into `$DOCKER_CONFIG/cli-plugins`.
@y
> [!NOTE]
>
> If `DOCKER_CONFIG` is set, Docker doesn't look in `~/.docker/cli-plugins`.
> Run `brew info --cask offload` and follow its caveats to link the
> plugin into `$DOCKER_CONFIG/cli-plugins`.
@z

@x
> [!NOTE]
>
> Docker Desktop includes its own copy of the plugin. If Docker Desktop is
> installed and your plugin is older than the one Docker Desktop includes,
> Docker Desktop replaces your plugin with its copy. If your plugin is newer,
> Docker Desktop keeps it.
@y
> [!NOTE]
>
> Docker Desktop includes its own copy of the plugin. If Docker Desktop is
> installed and your plugin is older than the one Docker Desktop includes,
> Docker Desktop replaces your plugin with its copy. If your plugin is newer,
> Docker Desktop keeps it.
@z

@x
{{< /tab >}}
{{< tab name="macOS archive" >}}
@y
{{< /tab >}}
{{< tab name="macOS archive" >}}
@z

@x
1. Download the archive and its checksum file, then verify the checksum:
@y
1. Download the archive and its checksum file, then verify the checksum:
@z

@x
   ```console
   $ VERSION={{% param "offload_version" %}}
   $ ARCH=aarch64
   $ BASE=https://download.docker.com/mac/static/stable/$ARCH/offload
   $ curl -fsSLO $BASE/docker-offload-plugin_$VERSION.tgz
   $ curl -fsSLO $BASE/docker-offload-plugin_$VERSION.tgz.sha256
   $ shasum -a 256 -c docker-offload-plugin_$VERSION.tgz.sha256
   ```
@y
   ```console
   $ VERSION={{% param "offload_version" %}}
   $ ARCH=aarch64
   $ BASE=https://download.docker.com/mac/static/stable/$ARCH/offload
   $ curl -fsSLO $BASE/docker-offload-plugin_$VERSION.tgz
   $ curl -fsSLO $BASE/docker-offload-plugin_$VERSION.tgz.sha256
   $ shasum -a 256 -c docker-offload-plugin_$VERSION.tgz.sha256
   ```
@z

@x
   On a Mac with an Intel chip, set `ARCH=x86_64`.
@y
   On a Mac with an Intel chip, set `ARCH=x86_64`.
@z

@x
2. Extract the archive and copy the plugin to a Docker CLI plugin directory:
@y
2. Extract the archive and copy the plugin to a Docker CLI plugin directory:
@z

@x
   ```console
   $ tar -xzf docker-offload-plugin_$VERSION.tgz
   $ mkdir -p ~/.docker/cli-plugins
   $ cp cli-plugins/docker-offload ~/.docker/cli-plugins/
   $ chmod +x ~/.docker/cli-plugins/docker-offload
   ```
@y
   ```console
   $ tar -xzf docker-offload-plugin_$VERSION.tgz
   $ mkdir -p ~/.docker/cli-plugins
   $ cp cli-plugins/docker-offload ~/.docker/cli-plugins/
   $ chmod +x ~/.docker/cli-plugins/docker-offload
   ```
@z

@x
   If `DOCKER_CONFIG` is set, use `cli-plugins` inside that directory instead of
   `~/.docker`.
@y
   If `DOCKER_CONFIG` is set, use `cli-plugins` inside that directory instead of
   `~/.docker`.
@z

@x
> [!NOTE]
>
> Docker Desktop includes its own copy of the plugin. If Docker Desktop is
> installed and your plugin is older than the one Docker Desktop includes,
> Docker Desktop replaces your plugin with its copy. If your plugin is newer,
> Docker Desktop keeps it.
@y
> [!NOTE]
>
> Docker Desktop includes its own copy of the plugin. If Docker Desktop is
> installed and your plugin is older than the one Docker Desktop includes,
> Docker Desktop replaces your plugin with its copy. If your plugin is newer,
> Docker Desktop keeps it.
@z

@x
{{< /tab >}}
{{< tab name="Linux archive" >}}
@y
{{< /tab >}}
{{< tab name="Linux archive" >}}
@z

@x
1. Download the archive and its checksum file, then verify the checksum:
@y
1. Download the archive and its checksum file, then verify the checksum:
@z

@x
   ```console
   $ VERSION={{% param "offload_version" %}}
   $ ARCH=$(uname -m)
   $ BASE=https://download.docker.com/linux/static/stable/$ARCH/offload
   $ curl -fsSLO $BASE/docker-offload-plugin_$VERSION.tgz
   $ curl -fsSLO $BASE/docker-offload-plugin_$VERSION.tgz.sha256
   $ sha256sum -c docker-offload-plugin_$VERSION.tgz.sha256
   ```
@y
   ```console
   $ VERSION={{% param "offload_version" %}}
   $ ARCH=$(uname -m)
   $ BASE=https://download.docker.com/linux/static/stable/$ARCH/offload
   $ curl -fsSLO $BASE/docker-offload-plugin_$VERSION.tgz
   $ curl -fsSLO $BASE/docker-offload-plugin_$VERSION.tgz.sha256
   $ sha256sum -c docker-offload-plugin_$VERSION.tgz.sha256
   ```
@z

@x
   `uname -m` prints `x86_64` or `aarch64`, which match the download paths.
@y
   `uname -m` prints `x86_64` or `aarch64`, which match the download paths.
@z

@x
2. Extract the archive and copy the plugin to a Docker CLI plugin directory:
@y
2. Extract the archive and copy the plugin to a Docker CLI plugin directory:
@z

@x
   ```console
   $ tar -xzf docker-offload-plugin_$VERSION.tgz
   $ mkdir -p ~/.docker/cli-plugins
   $ cp cli-plugins/docker-offload ~/.docker/cli-plugins/
   $ chmod +x ~/.docker/cli-plugins/docker-offload
   ```
@y
   ```console
   $ tar -xzf docker-offload-plugin_$VERSION.tgz
   $ mkdir -p ~/.docker/cli-plugins
   $ cp cli-plugins/docker-offload ~/.docker/cli-plugins/
   $ chmod +x ~/.docker/cli-plugins/docker-offload
   ```
@z

@x
   If `DOCKER_CONFIG` is set, use `cli-plugins` inside that directory instead of
   `~/.docker`.
@y
   If `DOCKER_CONFIG` is set, use `cli-plugins` inside that directory instead of
   `~/.docker`.
@z

@x
{{< /tab >}}
{{< tab name="Windows archive" >}}
@y
{{< /tab >}}
{{< tab name="Windows archive" >}}
@z

@x
1. Download the archive and its checksum file, then print the archive's hash:
@y
1. Download the archive and its checksum file, then print the archive's hash:
@z

@x
   ```powershell
   $Version = "{{% param "offload_version" %}}"
   $Arch = "x86_64"
   $Base = "https://download.docker.com/win/static/stable/$Arch/offload"
   $File = "docker-offload-plugin_$Version.zip"
   Invoke-WebRequest "$Base/$File" -OutFile $File
   Invoke-WebRequest "$Base/$File.sha256" -OutFile "$File.sha256"
   (Get-FileHash $File -Algorithm SHA256).Hash
   ```
@y
   ```powershell
   $Version = "{{% param "offload_version" %}}"
   $Arch = "x86_64"
   $Base = "https://download.docker.com/win/static/stable/$Arch/offload"
   $File = "docker-offload-plugin_$Version.zip"
   Invoke-WebRequest "$Base/$File" -OutFile $File
   Invoke-WebRequest "$Base/$File.sha256" -OutFile "$File.sha256"
   (Get-FileHash $File -Algorithm SHA256).Hash
   ```
@z

@x
   On an Arm-based PC, set `$Arch = "aarch64"`. Compare the printed hash with the
   one in the `.sha256` file.
@y
   On an Arm-based PC, set `$Arch = "aarch64"`. Compare the printed hash with the
   one in the `.sha256` file.
@z

@x
2. Extract the archive and copy `cli-plugins\docker-offload.exe` to one of these
   directories:
@y
2. Extract the archive and copy `cli-plugins\docker-offload.exe` to one of these
   directories:
@z

@x
   - For your user: `%USERPROFILE%\.docker\cli-plugins\`. If `DOCKER_CONFIG` is
     set, use `cli-plugins` inside that directory.
   - For all users: `%ProgramFiles%\Docker\cli-plugins\`.
@y
   - For your user: `%USERPROFILE%\.docker\cli-plugins\`. If `DOCKER_CONFIG` is
     set, use `cli-plugins` inside that directory.
   - For all users: `%ProgramFiles%\Docker\cli-plugins\`.
@z

@x
{{< /tab >}}
{{< /tabs >}}
@y
{{< /tab >}}
{{< /tabs >}}
@z

@x
## Verify the installation
@y
## Verify the installation
@z

@x
```console
$ docker offload version
```
@y
```console
$ docker offload version
```
@z

@x
If Docker doesn't recognize the `offload` command, check that the plugin is in a
Docker CLI plugin directory and, on macOS and Linux, that it's executable.
@y
If Docker doesn't recognize the `offload` command, check that the plugin is in a
Docker CLI plugin directory and, on macOS and Linux, that it's executable.
@z

@x
## Create a sandbox
@y
## Create a sandbox
@z

@x
Docker Offload uses your Docker account for authentication. Sign in with
`docker login`, then create your sandbox:
@y
Docker Offload uses your Docker account for authentication. Sign in with
`docker login`, then create your sandbox:
@z

@x
```console
$ docker login
$ docker offload create
```
@y
```console
$ docker login
$ docker offload create
```
@z

@x
To continue, see the [quickstart](quickstart.md#step-1-create-a-cloud-sandbox).
@y
To continue, see the [quickstart](quickstart.md#step-1-create-a-cloud-sandbox).
@z

@x
## Update or remove the plugin
@y
## Update or remove the plugin
@z

@x
If you installed the plugin from a package, `apt-get upgrade` or `dnf upgrade`
updates it along with your other packages. To remove it:
@y
If you installed the plugin from a package, `apt-get upgrade` or `dnf upgrade`
updates it along with your other packages. To remove it:
@z

@x
```console
$ sudo apt-get remove docker-offload-plugin
$ sudo dnf remove docker-offload-plugin
```
@y
```console
$ sudo apt-get remove docker-offload-plugin
$ sudo dnf remove docker-offload-plugin
```
@z

@x
Use the command for your package manager.
@y
Use the command for your package manager.
@z

@x
If you installed the plugin with Homebrew, update it with:
@y
If you installed the plugin with Homebrew, update it with:
@z

@x
```console
$ brew upgrade --cask offload
```
@y
```console
$ brew upgrade --cask offload
```
@z

@x
To remove it:
@y
To remove it:
@z

@x
```console
$ brew uninstall --cask offload
```
@y
```console
$ brew uninstall --cask offload
```
@z

@x
If you installed from an archive, update by copying the new version's
`cli-plugins/docker-offload` over the installed file. To remove it, delete that
file from the `cli-plugins` directory you installed it into.
@y
If you installed from an archive, update by copying the new version's
`cli-plugins/docker-offload` over the installed file. To remove it, delete that
file from the `cli-plugins` directory you installed it into.
@z
