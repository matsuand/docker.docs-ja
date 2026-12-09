%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
description: Frequently asked Docker Desktop questions for all platforms
keywords: desktop, mac, windows, faqs
title: General FAQs for Desktop
linkTitle: General
tags: [FAQ]
@y
description: Frequently asked Docker Desktop questions for all platforms
keywords: desktop, mac, windows, faqs
title: General FAQs for Desktop
linkTitle: General
tags: [FAQ]
@z

@x
{{% question title="Can I use Docker Desktop offline?" level="3" %}}
@y
{{% question title="Can I use Docker Desktop offline?" level="3" %}}
@z

@x
Yes, you can use Docker Desktop offline. However, you
cannot access features that require an active internet
connection. Additionally, any functionality that requires you to sign in won't work while using Docker Desktop offline or in air-gapped environments.
@y
Yes, you can use Docker Desktop offline. However, you
cannot access features that require an active internet
connection. Additionally, any functionality that requires you to sign in won't work while using Docker Desktop offline or in air-gapped environments.
@z

@x
{{% /question %}}
@y
{{% /question %}}
@z

@x
{{% question title="How do I connect to the remote Docker Engine API?" level="3" %}}
@y
{{% question title="How do I connect to the remote Docker Engine API?" level="3" %}}
@z

@x
To connect to the remote Engine API, you might need to provide the location of the Engine API for Docker clients and development tools.
@y
To connect to the remote Engine API, you might need to provide the location of the Engine API for Docker clients and development tools.
@z

@x
Mac and Windows WSL 2 users can connect to the Docker Engine through a Unix socket: `unix:///var/run/docker.sock`. Docker Desktop for Linux uses a [per-user socket](linuxfaqs.md#how-do-i-use-docker-sdks-with-docker-desktop-for-linux) located at `~/.docker/desktop/docker.sock` instead of the system-wide `/var/run/docker.sock`.
@y
Mac and Windows WSL 2 users can connect to the Docker Engine through a Unix socket: `unix:///var/run/docker.sock`. Docker Desktop for Linux uses a [per-user socket](linuxfaqs.md#how-do-i-use-docker-sdks-with-docker-desktop-for-linux) located at `~/.docker/desktop/docker.sock` instead of the system-wide `/var/run/docker.sock`.
@z

@x
If you are working with applications like [Apache Maven](https://maven.apache.org/)
that expect settings for `DOCKER_HOST` and `DOCKER_CERT_PATH` environment
variables, specify these to connect to Docker instances through Unix sockets.
@y
If you are working with applications like [Apache Maven](https://maven.apache.org/)
that expect settings for `DOCKER_HOST` and `DOCKER_CERT_PATH` environment
variables, specify these to connect to Docker instances through Unix sockets.
@z

@x
For example:
@y
For example:
@z

% snip command...

@x
Docker Desktop Windows users can connect to the Docker Engine through a **named pipe**: `npipe:////./pipe/docker_engine`, or **TCP socket** at this URL:
`tcp://localhost:2375`.
@y
Docker Desktop Windows users can connect to the Docker Engine through a **named pipe**: `npipe:////./pipe/docker_engine`, or **TCP socket** at this URL:
`tcp://localhost:2375`.
@z

@x
For details, see [Docker Engine API](/reference/api/engine/_index.md).
@y
For details, see [Docker Engine API](/reference/api/engine/_index.md).
@z

@x
{{% /question %}}
@y
{{% /question %}}
@z

@x
{{% question title="How do I connect from a container to a service on the host?" level="3" %}}
@y
{{% question title="How do I connect from a container to a service on the host?" level="3" %}}
@z

@x
The host has a changing IP address, or none if you have no network access.
It is recommend that you connect to the special DNS name `host.docker.internal`,
which resolves to the internal IP address used by the host.
@y
The host has a changing IP address, or none if you have no network access.
It is recommend that you connect to the special DNS name `host.docker.internal`,
which resolves to the internal IP address used by the host.
@z

@x
For more information and examples, see [how to connect from a container to a service on the host](/manuals/desktop/features/networking.md#connect-a-container-to-a-service-on-the-host).
@y
For more information and examples, see [how to connect from a container to a service on the host](/manuals/desktop/features/networking.md#connect-a-container-to-a-service-on-the-host).
@z

@x
{{% /question %}}
@y
{{% /question %}}
@z

@x
{{% question title="Can I pass through a USB device to a container?" level="3" %}}
@y
{{% question title="Can I pass through a USB device to a container?" level="3" %}}
@z

@x
Docker Desktop does not support direct USB device passthrough. However, you can use USB over IP to connect common USB devices to the Docker Desktop VM and in turn be forwarded to a container. For more details, see [Using USB/IP with Docker Desktop](/manuals/desktop/features/usbip.md).
@y
Docker Desktop does not support direct USB device passthrough. However, you can use USB over IP to connect common USB devices to the Docker Desktop VM and in turn be forwarded to a container. For more details, see [Using USB/IP with Docker Desktop](/manuals/desktop/features/usbip.md).
@z

@x
{{% /question %}}
@y
{{% /question %}}
@z

@x
{{% question title="How do I verify Docker Desktop is using a proxy server ?" level="3" %}}
@y
{{% question title="How do I verify Docker Desktop is using a proxy server ?" level="3" %}}
@z

@x
To verify, look at the most recent events logged in `httpproxy.log`. This is located at `~/Library/Containers/com.docker.docker/Data/log/host` on macOS or `%LOCALAPPDATA%/Docker/log/host/` on Windows. 
@y
To verify, look at the most recent events logged in `httpproxy.log`. This is located at `~/Library/Containers/com.docker.docker/Data/log/host` on macOS or `%LOCALAPPDATA%/Docker/log/host/` on Windows. 
@z

@x
The following shows a few examples of what you can expect to see:
@y
The following shows a few examples of what you can expect to see:
@z

@x
- Docker Desktop using app level settings (proxy mode manual) for proxy:
@y
- Docker Desktop using app level settings (proxy mode manual) for proxy:
@z

% snip command...

@x
- Docker Desktop using system level settings (proxy mode system) for proxy:
@y
- Docker Desktop using system level settings (proxy mode system) for proxy:
@z

% snip command...

@x
- Docker Desktop is not configured to use a proxy server:
@y
- Docker Desktop is not configured to use a proxy server:
@z

% snip command...

@x
- Docker Desktop is configured to use app level settings (proxy mode manual) and using a PAC file:
@y
- Docker Desktop is configured to use app level settings (proxy mode manual) and using a PAC file:
@z

% snip command...

@x
- Connect request using the configured proxy server:
@y
- Connect request using the configured proxy server:
@z

% snip command...

@x
{{% /question %}}
@y
{{% /question %}}
@z

@x
{{% question title="Why is Kubernetes stuck on \"Starting\" behind a corporate proxy?" level="3" %}}
@y
{{% question title="Why is Kubernetes stuck on \"Starting\" behind a corporate proxy?" level="3" %}}
@z

@x
If your machine sets the `HTTP_PROXY` or `HTTPS_PROXY` environment variables,
and `NO_PROXY` doesn't include `kubernetes.docker.internal`, requests to the
Kubernetes API server go to the proxy instead of the local cluster. The
Docker Desktop `kubeconfig` uses `kubernetes.docker.internal` as the server
address. The proxy can't reach it and returns an error such as `502 Bad Gateway`
or `Forbidden`. The IP address `127.0.0.1` is never proxied, which is why
connecting to the cluster directly works.
@y
If your machine sets the `HTTP_PROXY` or `HTTPS_PROXY` environment variables,
and `NO_PROXY` doesn't include `kubernetes.docker.internal`, requests to the
Kubernetes API server go to the proxy instead of the local cluster. The
Docker Desktop `kubeconfig` uses `kubernetes.docker.internal` as the server
address. The proxy can't reach it and returns an error such as `502 Bad Gateway`
or `Forbidden`. The IP address `127.0.0.1` is never proxied, which is why
connecting to the cluster directly works.
@z

@x
You might see the following symptoms:
@y
You might see the following symptoms:
@z

@x
- Docker Desktop shows **Starting - waiting for node to be ready** and never
  finishes.
- `kubectl get nodes` fails with an error such as
  `Get "https://kubernetes.docker.internal:6443/...": Bad Gateway` or
  `Forbidden`.
- The cluster is running. `docker ps` shows the control plane containers as up.
@y
- Docker Desktop shows **Starting - waiting for node to be ready** and never
  finishes.
- `kubectl get nodes` fails with an error such as
  `Get "https://kubernetes.docker.internal:6443/...": Bad Gateway` or
  `Forbidden`.
- The cluster is running. `docker ps` shows the control plane containers as up.
@z

@x
To confirm the proxy is the cause, run the following commands in PowerShell:
@y
To confirm the proxy is the cause, run the following commands in PowerShell:
@z

% snip command...

@x
If the proxy is the cause, the second command returns a `502` status, and the
third returns `200` and the Kubernetes version as JSON.
@y
If the proxy is the cause, the second command returns a `502` status, and the
third returns `200` and the Kubernetes version as JSON.
@z

@x
To fix the issue, add `kubernetes.docker.internal` to `NO_PROXY`. The following
command sets `NO_PROXY` for the current user. It replaces the existing value, so
include your existing entries in the list:
@y
To fix the issue, add `kubernetes.docker.internal` to `NO_PROXY`. The following
command sets `NO_PROXY` for the current user. It replaces the existing value, so
include your existing entries in the list:
@z

% snip command...

@x
{{% /question %}}
@y
{{% /question %}}
@z

@x
{{% question title="How do I run Docker Desktop without administrator privileges?" level="3" %}}
@y
{{% question title="How do I run Docker Desktop without administrator privileges?" level="3" %}}
@z

@x
Docker Desktop requires administrator privileges only for installation. Once installed, administrator privileges are not needed to run it. However, for non-admin users to run Docker Desktop, it must be installed using a specific installer flag and meet certain prerequisites, which vary by platform.
@y
Docker Desktop requires administrator privileges only for installation. Once installed, administrator privileges are not needed to run it. However, for non-admin users to run Docker Desktop, it must be installed using a specific installer flag and meet certain prerequisites, which vary by platform.
@z

@x
{{< tabs >}}
{{< tab name="Mac" >}}
@y
{{< tabs >}}
{{< tab name="Mac" >}}
@z

@x
To run Docker Desktop on Mac without requiring administrator privileges, install via the command line and pass the `--user=<userid>` installer flag:
@y
To run Docker Desktop on Mac without requiring administrator privileges, install via the command line and pass the `--user=<userid>` installer flag:
@z

% snip command...

@x
You can then sign in to your machine with the user ID specified, and launch Docker Desktop. 
@y
You can then sign in to your machine with the user ID specified, and launch Docker Desktop. 
@z

@x
> [!NOTE]
> 
> Before launching Docker Desktop, if a `settings-store.json` file already exists in the `~/Library/Group Containers/group.com.docker/` directory, you will see a **Finish setting up Docker Desktop** window that prompts for administrator privileges when you select **Finish**. To avoid this, ensure you delete the `settings-store.json` file left behind from any previous installations before launching the application.
@y
> [!NOTE]
> 
> Before launching Docker Desktop, if a `settings-store.json` file already exists in the `~/Library/Group Containers/group.com.docker/` directory, you will see a **Finish setting up Docker Desktop** window that prompts for administrator privileges when you select **Finish**. To avoid this, ensure you delete the `settings-store.json` file left behind from any previous installations before launching the application.
@z

@x
{{< /tab >}}
{{< tab name="Windows" >}}
@y
{{< /tab >}}
{{< tab name="Windows" >}}
@z

@x
> [!NOTE]
>
> If you are using the WSL 2 backend, first make sure that you meet the [minimum required version](/manuals/desktop/features/wsl/best-practices.md) for WSL 2. Otherwise, update WSL 2 first.  
@y
> [!NOTE]
>
> If you are using the WSL 2 backend, first make sure that you meet the [minimum required version](/manuals/desktop/features/wsl/best-practices.md) for WSL 2. Otherwise, update WSL 2 first.  
@z

@x
To run Docker Desktop on Windows without requiring administrator privileges, install via the command line and pass the `--always-run-service` installer flag.
@y
To run Docker Desktop on Windows without requiring administrator privileges, install via the command line and pass the `--always-run-service` installer flag.
@z

% snip command...

@x
{{< /tab >}}
{{< /tabs >}}
@y
{{< /tab >}}
{{< /tabs >}}
@z

@x
{{% /question %}}
@y
{{% /question %}}
@z
