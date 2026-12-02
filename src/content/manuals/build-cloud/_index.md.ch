%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

% __SUBDIR__ 対応 / .md リンクへの (no slash) 対応

@x
title: Docker Build Cloud
@y
title: Docker Build Cloud
@z

@x
description: Find documentation on Docker Build Cloud to help you build your container images faster, both locally and in CI
keywords: build, cloud, cloud build, remote builder
@y
description: Find documentation on Docker Build Cloud to help you build your container images faster, both locally and in CI
keywords: build, cloud, cloud build, remote builder
@z

@x
  - title: "Set up a builder"
    description: "Connect your local environment to a cloud builder."
    link: /build-cloud/setup/
    icon: rocket
@y
  - title: "Set up a builder"
    description: "Connect your local environment to a cloud builder."
    link: __SUBDIR__/build-cloud/setup/
    icon: rocket
@z

@x
  - title: "Build with Docker Build Cloud"
    description: "Run builds using your cloud builder."
    link: /build-cloud/usage/
    icon: terminal
@y
  - title: "Build with Docker Build Cloud"
    description: "Run builds using your cloud builder."
    link: __SUBDIR__/build-cloud/usage/
    icon: terminal
@z

@x
  - title: "Continuous integration"
    description: "Use Docker Build Cloud in your CI pipeline."
    link: /build-cloud/ci/
    icon: code
@y
  - title: "Continuous integration"
    description: "Use Docker Build Cloud in your CI pipeline."
    link: __SUBDIR__/build-cloud/ci/
    icon: code
@z

@x
  - title: "Builder settings"
    description: "Manage settings for your cloud builder."
    link: /build-cloud/builder-settings/
    icon: settings
@y
  - title: "Builder settings"
    description: "Manage settings for your cloud builder."
    link: __SUBDIR__/build-cloud/builder-settings/
    icon: settings
@z

@x
  - title: "Optimize builds"
    description: "Improve performance when building in the cloud."
    link: /build-cloud/optimization/
    icon: cloud
@y
  - title: "Optimize builds"
    description: "Improve performance when building in the cloud."
    link: __SUBDIR__/build-cloud/optimization/
    icon: cloud
@z

@x
  - title: "Release notes"
    description: "Review Docker Build Cloud releases."
    link: /build-cloud/release-notes/
    icon: book-open
@y
  - title: "Release notes"
    description: "Review Docker Build Cloud releases."
    link: __SUBDIR__/build-cloud/release-notes/
    icon: book-open
@z

@x
Docker Build Cloud is a service that lets you build your container images
faster, both locally and in CI. Builds run on cloud infrastructure optimally
dimensioned for your workloads, no configuration required. The service uses a
remote build cache, ensuring fast builds anywhere and for all team members.
@y
Docker Build Cloud is a service that lets you build your container images
faster, both locally and in CI. Builds run on cloud infrastructure optimally
dimensioned for your workloads, no configuration required. The service uses a
remote build cache, ensuring fast builds anywhere and for all team members.
@z

@x
## How Docker Build Cloud works
@y
## Docker Build Cloud はどのように動作するか {#how-docker-build-cloud-works}
@z

@x
Using Docker Build Cloud is no different from running a regular build. You invoke a
build the same way you normally would, using `docker buildx build`. The
difference is in where and how that build gets executed.
@y
Using Docker Build Cloud is no different from running a regular build. You invoke a
build the same way you normally would, using `docker buildx build`. The
difference is in where and how that build gets executed.
@z

@x
By default when you invoke a build command, the build runs on a local instance
of BuildKit, bundled with the Docker daemon. With Docker Build Cloud, you send
the build request to a BuildKit instance running remotely, in the cloud.
All data is encrypted in transit.
@y
By default when you invoke a build command, the build runs on a local instance
of BuildKit, bundled with the Docker daemon. With Docker Build Cloud, you send
the build request to a BuildKit instance running remotely, in the cloud.
All data is encrypted in transit.
@z

@x
The remote builder executes the build steps, and sends the resulting build
output to the destination that you specify. For example, back to your local
Docker Engine image store, or to an image registry.
@y
The remote builder executes the build steps, and sends the resulting build
output to the destination that you specify. For example, back to your local
Docker Engine image store, or to an image registry.
@z

@x
Docker Build Cloud provides several benefits over local builds:
@y
Docker Build Cloud provides several benefits over local builds:
@z

@x
- Improved build speed
- Shared build cache
- Native multi-platform builds
@y
- Improved build speed
- Shared build cache
- Native multi-platform builds
@z

@x
And the best part: you don't need to worry about managing builders or
infrastructure. Just connect to your builders, and start building.
Each cloud builder provisioned to an organization is completely
isolated to a single Amazon EC2 instance, with a dedicated EBS volume for build
cache, and encryption in transit. That means there are no shared processes or
data between cloud builders.
@y
And the best part: you don't need to worry about managing builders or
infrastructure. Just connect to your builders, and start building.
Each cloud builder provisioned to an organization is completely
isolated to a single Amazon EC2 instance, with a dedicated EBS volume for build
cache, and encryption in transit. That means there are no shared processes or
data between cloud builders.
@z

@x
> [!NOTE]
> Docker Build Cloud is only available in the US East region.
@y
> [!NOTE]
> Docker Build Cloud is only available in the US East region.
@z

@x
## Get Docker Build Cloud
@y
## Get Docker Build Cloud
@z

@x
To get started with Docker Build Cloud,
[create a Docker account](/accounts/individual/create-account/). There are two options
to get access to Docker Build Cloud:
@y
To get started with Docker Build Cloud,
[create a Docker account](__SUBDIR__/accounts/individual/create-account/). There are two options
to get access to Docker Build Cloud:
@z

@x
- Users with a free Personal account can opt-in to a 7-day free trial, with the option
  to subscribe for access. To start your free trial, sign in to [Docker Build Cloud Dashboard](https://app.docker.com/build/) and follow the on-screen instructions.
- All users with a paid Docker subscription have access to Docker Build Cloud included
  with their Docker suite of products. See [Docker subscriptions and features](https://www.docker.com/pricing?ref=Docs&refAction=DocsBuildCloud) for more information.
@y
- Users with a free Personal account can opt-in to a 7-day free trial, with the option
  to subscribe for access. To start your free trial, sign in to [Docker Build Cloud Dashboard](https://app.docker.com/build/) and follow the on-screen instructions.
- All users with a paid Docker subscription have access to Docker Build Cloud included
  with their Docker suite of products. See [Docker subscriptions and features](https://www.docker.com/pricing?ref=Docs&refAction=DocsBuildCloud) for more information.
@z

@x
Once you've signed up and created a builder, continue by
[setting up the builder in your local environment](./setup.md).
@y
Once you've signed up and created a builder, continue by
[setting up the builder in your local environment](./setup.md).
@z

@x
For information about roles and permissions related to Docker Build Cloud, see
[Roles and Permissions](/manuals/security/roles-and-permissions/core-roles.md#docker-build-cloud).
@y
For information about roles and permissions related to Docker Build Cloud, see
[Roles and Permissions](manuals/security/roles-and-permissions/core-roles.md#docker-build-cloud).
@z
