%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

% .md リンクへの (no slash) 対応

@x
title: Get support for Docker products
linkTitle: Support
description: >-
  Find Docker support options, including paid subscription response times,
  the Support portal, Docker Desktop support scope, and community resources.
keywords: docker support, support portal, subscription support, premium
  support, support response times, severity levels, community forums,
  docker desktop support
@y
title: Get support for Docker products
linkTitle: Support
description: >-
  Find Docker support options, including paid subscription response times,
  the Support portal, Docker Desktop support scope, and community resources.
keywords: docker support, support portal, subscription support, premium
  support, support response times, severity levels, community forums,
  docker desktop support
@z

@x
  - title: "Support portal"
    description: "Create and track support cases for your paid subscription."
    link: /support/portal/
    icon: book-open
@y
  - title: "Support portal"
    description: "Create and track support cases for your paid subscription."
    link: __SUBDIR__/support/portal/
    icon: book-open
@z

@x
  - title: "Troubleshoot Docker Desktop"
    description: "Collect diagnostics and investigate Docker Desktop issues."
    link: /desktop/troubleshoot-and-support/troubleshoot/
    icon: search
@y
  - title: "Troubleshoot Docker Desktop"
    description: "Collect diagnostics and investigate Docker Desktop issues."
    link: __SUBDIR__/desktop/troubleshoot-and-support/troubleshoot/
    icon: search
@z

@x
Docker offers multiple support channels depending on your subscription
level and needs.
@y
Docker offers multiple support channels depending on your subscription
level and needs.
@z

@x
## Community support
@y
## Community support
@z

@x
All Docker users can seek support through community resources, where
Docker or the community responds on a best-effort basis:
@y
All Docker users can seek support through community resources, where
Docker or the community responds on a best-effort basis:
@z

@x
- [Docker Community Forums](https://forums.docker.com/)
- [Docker Community Slack](http://dockr.ly/comm-slack)
@y
- [Docker Community Forums](https://forums.docker.com/)
- [Docker Community Slack](http://dockr.ly/comm-slack)
@z

@x
## Paid subscription support
@y
## Paid subscription support
@z

@x
All Docker Pro, Team, and Business subscribers receive email support for
Docker products.
@y
All Docker Pro, Team, and Business subscribers receive email support for
Docker products.
@z

@x
> [!TIP]
>
> Before reaching out for support, review the troubleshooting documentation
> for your product.
@y
> [!TIP]
>
> Before reaching out for support, review the troubleshooting documentation
> for your product.
@z

@x
Paid subscribers create and track cases in the
[Docker Support portal](/manuals/support/portal.md).
[Who gets access](/manuals/support/portal.md#who-gets-access) covers
enrollment, including automatic access for Premium Support. See
[Severity levels](/manuals/support/portal.md#severity-levels) and
[Case statuses](/manuals/support/portal.md#case-statuses) on that page.
@y
Paid subscribers create and track cases in the
[Docker Support portal](manuals/support/portal.md).
[Who gets access](manuals/support/portal.md#who-gets-access) covers
enrollment, including automatic access for Premium Support. See
[Severity levels](manuals/support/portal.md#severity-levels) and
[Case statuses](manuals/support/portal.md#case-statuses) on that page.
@z

@x
### Support response times
@y
### Support response times
@z

@x
- Docker Pro: within 5 business days
- Docker Team: within 2 business days, 24×5 availability
- Docker Business: within 1 business day, 24×5 availability
@y
- Docker Pro: within 5 business days
- Docker Team: within 2 business days, 24×5 availability
- Docker Business: within 1 business day, 24×5 availability
@z

@x
Docker Verified Publisher (DVP) organizations follow the response times
for their Docker Pro, Team, or Business subscription. Without one of those
subscriptions, the following response times apply:
@y
Docker Verified Publisher (DVP) organizations follow the response times
for their Docker Pro, Team, or Business subscription. Without one of those
subscriptions, the following response times apply:
@z

@x
- DVP Starter: within 3 business days
- DVP Growth: within 2 business days, 24×5 availability
@y
- DVP Starter: within 3 business days
- DVP Growth: within 2 business days, 24×5 availability
@z

@x
> [!TIP]
>
> Premium Support with faster response times and 24×7 availability is
> available as an add-on for
> [Docker Business and Docker Hardened Images subscribers](https://www.docker.com/pricing?ref=Docs&refAction=DocsSupport).
@y
> [!TIP]
>
> Premium Support with faster response times and 24×7 availability is
> available as an add-on for
> [Docker Business and Docker Hardened Images subscribers](https://www.docker.com/pricing?ref=Docs&refAction=DocsSupport).
@z

@x
## Docker Desktop support
@y
## Docker Desktop support
@z

@x
Docker Desktop support is available with a paid subscription.
@y
Docker Desktop support is available with a paid subscription.
@z

@x
### Scope of support
@y
### Scope of support
@z

@x
{{< tabs >}}
{{< tab name="Covered" >}}
@y
{{< tabs >}}
{{< tab name="Covered" >}}
@z

@x
Docker Desktop support includes:
@y
Docker Desktop support includes:
@z

@x
- Configuration and installation issues
- Desktop updates
- Account management and billing
- Sign-in issues
- Push or pull issues, including rate limiting
- Automated builds
- Basic product how-to questions
- Application crashes or unexpected behavior
- On Windows: turning on virtualization in BIOS
- On Windows: turning on Windows features
- On Windows: running inside certain
  [VM or VDI environments](/manuals/desktop/setup/vm-vdi.md)
  (Docker Business only)
@y
- Configuration and installation issues
- Desktop updates
- Account management and billing
- Sign-in issues
- Push or pull issues, including rate limiting
- Automated builds
- Basic product how-to questions
- Application crashes or unexpected behavior
- On Windows: turning on virtualization in BIOS
- On Windows: turning on Windows features
- On Windows: running inside certain
  [VM or VDI environments](manuals/desktop/setup/vm-vdi.md)
  (Docker Business only)
@z

@x
{{< /tab >}}
{{< tab name="Not covered" >}}
@y
{{< /tab >}}
{{< tab name="Not covered" >}}
@z

@x
Docker Desktop support excludes:
@y
Docker Desktop support excludes:
@z

@x
- Unsupported operating systems, including beta and preview versions
- Versions older than the latest release (except Docker Business)
- Training, customization, and integration
- Altered or modified Docker software
- Docker Engine, Docker CLI, or other bundled Linux components
- Third-party applications not provided by Docker
- Features labeled as experimental
- Hardware malfunction, abuse, or improper use
- System and server administration activities
- Routine product maintenance (data backup, disk space, log rotation)
- Desktop as a production runtime
- Running containers of a different architecture using emulation
- Kubernetes
- Scale deployment and multi-machine installation
- Running multiple instances on a single machine
@y
- Unsupported operating systems, including beta and preview versions
- Versions older than the latest release (except Docker Business)
- Training, customization, and integration
- Altered or modified Docker software
- Docker Engine, Docker CLI, or other bundled Linux components
- Third-party applications not provided by Docker
- Features labeled as experimental
- Hardware malfunction, abuse, or improper use
- System and server administration activities
- Routine product maintenance (data backup, disk space, log rotation)
- Desktop as a production runtime
- Running containers of a different architecture using emulation
- Kubernetes
- Scale deployment and multi-machine installation
- Running multiple instances on a single machine
@z

@x
{{< /tab >}}
{{< /tabs >}}
@y
{{< /tab >}}
{{< /tabs >}}
@z

@x
### Supported versions
@y
### Supported versions
@z

@x
Docker Desktop support is scoped by plan:
@y
Docker Desktop support is scoped by plan:
@z

@x
| Plan | Supported versions | Machines per subscription |
| :--- | :--- | :--- |
| Docker Pro | Latest only | One |
| Docker Team | Latest only | One per subscription seat |
| Docker Business | Latest plus versions up to six months older (fixes on latest only) | Unlimited |
@y
| Plan | Supported versions | Machines per subscription |
| :--- | :--- | :--- |
| Docker Pro | Latest only | One |
| Docker Team | Latest only | One per subscription seat |
| Docker Business | Latest plus versions up to six months older (fixes on latest only) | Unlimited |
@z

@x
### Diagnostic data and privacy
@y
### Diagnostic data and privacy
@z

@x
- Diagnostics bundles may contain personal data such as usernames and IP
  addresses.
- Access is limited to Docker, Inc. employees directly involved in
  diagnosing the issue.
- Docker, Inc. deletes uploaded bundles after 30 days by default.
- To request earlier removal, provide the diagnostics ID or your GitHub
  ID.
- Docker, Inc. uses the data only to investigate specific user issues but
  may derive high-level (non-personal) metrics.
@y
- Diagnostics bundles may contain personal data such as usernames and IP
  addresses.
- Access is limited to Docker, Inc. employees directly involved in
  diagnosing the issue.
- Docker, Inc. deletes uploaded bundles after 30 days by default.
- To request earlier removal, provide the diagnostics ID or your GitHub
  ID.
- Docker, Inc. uses the data only to investigate specific user issues but
  may derive high-level (non-personal) metrics.
@z

@x
For more information, see the
[Docker Data Processing Agreement](https://www.docker.com/legal/data-processing-agreement).
@y
For more information, see the
[Docker Data Processing Agreement](https://www.docker.com/legal/data-processing-agreement).
@z

@x
## Next steps
@y
## Next steps
@z

@x
- Create and track a case in the
  [Docker Support portal](/manuals/support/portal.md)
- Review system requirements:
  [Mac](/manuals/desktop/setup/install/mac-install.md#system-requirements),
  [Windows](/manuals/desktop/setup/install/windows-install.md#system-requirements),
  [Linux](/manuals/desktop/setup/install/linux/_index.md#system-requirements)
- Explore the [Docker Desktop issue tracker](https://github.com/docker/desktop-feedback)
@y
- Create and track a case in the
  [Docker Support portal](manuals/support/portal.md)
- Review system requirements:
  [Mac](manuals/desktop/setup/install/mac-install.md#system-requirements),
  [Windows](manuals/desktop/setup/install/windows-install.md#system-requirements),
  [Linux](manuals/desktop/setup/install/linux/_index.md#system-requirements)
- Explore the [Docker Desktop issue tracker](https://github.com/docker/desktop-feedback)
@z
