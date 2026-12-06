%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

% __SUBDIR__ 対応

@x
title: Workload specification
description: Explore all the workload attributes shared by services and jobs.
keywords: compose, compose specification, workload, services, jobs, compose file reference
@y
title: Workload specification
description: Explore all the workload attributes shared by services and jobs.
keywords: compose, compose specification, workload, services, jobs, compose file reference
@z

@x
{{% include "compose/attribute-locations.md" %}}
@y
{{% include "compose/attribute-locations.md" %}}
@z

@x
## Attributes
@y
## Attributes
@z

@x
<!-- vale off(Docker.HeadingSentenceCase.yml) -->
@y
<!-- vale off(Docker.HeadingSentenceCase.yml) -->
@z

@x
### `build`
@y
### `build`
@z

@x
`build` specifies the build configuration for creating a container image from source, as defined in the [Compose Build Specification](build.md).
@y
`build` specifies the build configuration for creating a container image from source, as defined in the [Compose Build Specification](build.md).
@z

@x
### `depends_on`
@y
### `depends_on`
@z

@x
{{% include "compose/services-depends-on.md" %}}
@y
{{% include "compose/services-depends-on.md" %}}
@z

@x
`depends_on` behaves differently for services and jobs:
@y
`depends_on` behaves differently for services and jobs:
@z

@x
- A service can only depend on other services. It can't depend on a [job](jobs.md).
- A job can depend on services and on other jobs. `docker compose run` starts the services and runs the jobs that a job depends on first. A job that another job depends on runs as a regular container and has no run record. Docker Engine doesn't evaluate `depends_on` when it starts a scheduled job.
@y
- A service can only depend on other services. It can't depend on a [job](jobs.md).
- A job can depend on services and on other jobs. `docker compose run` starts the services and runs the jobs that a job depends on first. A job that another job depends on runs as a regular container and has no run record. Docker Engine doesn't evaluate `depends_on` when it starts a scheduled job.
@z

@x
#### Short syntax
@y
#### Short syntax
@z

@x
The short syntax variant only specifies service names of the dependencies.
Service dependencies cause the following behaviors:
@y
The short syntax variant only specifies service names of the dependencies.
Service dependencies cause the following behaviors:
@z

@x
- Compose creates services in dependency order. In the following
  example, `db` and `redis` are created before `web`.
@y
- Compose creates services in dependency order. In the following
  example, `db` and `redis` are created before `web`.
@z

@x
- Compose removes services in dependency order. In the following
  example, `web` is removed before `db` and `redis`.
@y
- Compose removes services in dependency order. In the following
  example, `web` is removed before `db` and `redis`.
@z

@x
Simple example:
@y
Simple example:
@z

@x
```yml
services:
  web:
    build: .
    depends_on:
      - db
      - redis
  redis:
    image: redis
  db:
    image: postgres:18
```
@y
```yml
services:
  web:
    build: .
    depends_on:
      - db
      - redis
  redis:
    image: redis
  db:
    image: postgres:18
```
@z

@x
Compose guarantees dependency services have been started before
starting a dependent service.
With short syntax, Compose does not wait for dependency services to be "healthy" before
starting a dependent service.
@y
Compose guarantees dependency services have been started before
starting a dependent service.
With short syntax, Compose does not wait for dependency services to be "healthy" before
starting a dependent service.
@z

@x
#### Long syntax
@y
#### Long syntax
@z

@x
The long form syntax enables the configuration of additional fields that can't be
expressed in the short form.
@y
The long form syntax enables the configuration of additional fields that can't be
expressed in the short form.
@z

@x
- `restart`: When set to `true` Compose restarts this service after it updates the dependency service.
  This applies to an explicit restart controlled by a Compose operation, and excludes automated restart by the container runtime
  after the container dies.
- `condition`: Sets the condition under which dependency is considered satisfied
  - `service_started`: An equivalent of the short syntax described previously
  - `service_healthy`: Specifies that a dependency is expected to be "healthy"
    (as indicated by [`healthcheck`](#healthcheck)) before starting a dependent
    service.
  - `service_completed_successfully`: Specifies that a dependency is expected to run
    to successful completion before starting a dependent service.
- `required`: When set to `false` Compose only warns you when the dependency service isn't started or available. If it's not defined the default value of `required` is `true`. 
@y
- `restart`: When set to `true` Compose restarts this service after it updates the dependency service.
  This applies to an explicit restart controlled by a Compose operation, and excludes automated restart by the container runtime
  after the container dies.
- `condition`: Sets the condition under which dependency is considered satisfied
  - `service_started`: An equivalent of the short syntax described previously
  - `service_healthy`: Specifies that a dependency is expected to be "healthy"
    (as indicated by [`healthcheck`](#healthcheck)) before starting a dependent
    service.
  - `service_completed_successfully`: Specifies that a dependency is expected to run
    to successful completion before starting a dependent service.
- `required`: When set to `false` Compose only warns you when the dependency service isn't started or available. If it's not defined the default value of `required` is `true`. 
@z

@x
Service dependencies cause the following behaviors:
@y
Service dependencies cause the following behaviors:
@z

@x
- Compose creates services in dependency order. In the following
  example, `db` and `redis` are created before `web`.
@y
- Compose creates services in dependency order. In the following
  example, `db` and `redis` are created before `web`.
@z

@x
- Compose waits for healthchecks to pass on dependencies
  marked with `service_healthy`. In the following example, `db` is expected to
  be "healthy" before `web` is created.
@y
- Compose waits for healthchecks to pass on dependencies
  marked with `service_healthy`. In the following example, `db` is expected to
  be "healthy" before `web` is created.
@z

@x
- Compose removes services in dependency order. In the following
  example, `web` is removed before `db` and `redis`.
@y
- Compose removes services in dependency order. In the following
  example, `web` is removed before `db` and `redis`.
@z

@x
```yml
services:
  web:
    build: .
    depends_on:
      db:
        condition: service_healthy
        restart: true
      redis:
        condition: service_started
  redis:
    image: redis
  db:
    image: postgres:18
```
@y
```yml
services:
  web:
    build: .
    depends_on:
      db:
        condition: service_healthy
        restart: true
      redis:
        condition: service_started
  redis:
    image: redis
  db:
    image: postgres:18
```
@z

@x
Compose guarantees dependency services are started before
starting a dependent service.
Compose guarantees dependency services marked with
`service_healthy` are "healthy" before starting a dependent service.
@y
Compose guarantees dependency services are started before
starting a dependent service.
Compose guarantees dependency services marked with
`service_healthy` are "healthy" before starting a dependent service.
@z

@x
### `expose`
@y
### `expose`
@z

@x
`expose` defines the (incoming) port or a range of ports that Compose exposes from the container. These ports must be
accessible to linked services and should not be published to the host machine. Only the internal container
ports can be specified.
@y
`expose` defines the (incoming) port or a range of ports that Compose exposes from the container. These ports must be
accessible to linked services and should not be published to the host machine. Only the internal container
ports can be specified.
@z

@x
Syntax is `<portnum>/[<proto>]` or `<startport-endport>/[<proto>]` for a port range.
When not explicitly set, `tcp` protocol is used.
@y
Syntax is `<portnum>/[<proto>]` or `<startport-endport>/[<proto>]` for a port range.
When not explicitly set, `tcp` protocol is used.
@z

@x
```yml
expose:
  - "3000"
  - "8000"
  - "8080-8085/tcp"
```
@y
```yml
expose:
  - "3000"
  - "8000"
  - "8080-8085/tcp"
```
@z

@x
> [!NOTE]
>
> If the Dockerfile for the image already exposes ports, it is visible to other containers on the network even if `expose` is not set in your Compose file.
@y
> [!NOTE]
>
> If the Dockerfile for the image already exposes ports, it is visible to other containers on the network even if `expose` is not set in your Compose file.
@z

@x
### `extends`
@y
### `extends`
@z

@x
`extends` lets you share a common configuration among different files or projects. Define a set of options once, then reference it from a service or job and override the attributes you need.
@y
`extends` lets you share a common configuration among different files or projects. Define a set of options once, then reference it from a service or job and override the attributes you need.
@z

@x
A service can only extend another service, and a job can only extend another job. The `extends` value is a mapping with a required `service` key and an optional `file` key:
@y
A service can only extend another service, and a job can only extend another job. The `extends` value is a mapping with a required `service` key and an optional `file` key:
@z

@x
- `service`: The name of the service or job to use as a base, for example `web` or `database`.
- `file`: The location of a Compose configuration file defining that service or job. A job's file must be declared under the `jobs` top-level element.
@y
- `service`: The name of the service or job to use as a base, for example `web` or `database`.
- `file`: The location of a Compose configuration file defining that service or job. A job's file must be declared under the `jobs` top-level element.
@z

@x
```yaml
extends:
  file: common.yml
  service: webapp
```
@y
```yaml
extends:
  file: common.yml
  service: webapp
```
@z

@x
When `file` isn't set, the referenced job or service is declared in the same Compose file.
@y
When `file` isn't set, the referenced job or service is declared in the same Compose file.
@z

@x
```yaml
jobs:
  base-task:
    image: myapp:latest
    environment:
      LOG_LEVEL: info
    triggers:
      manual: true
@y
```yaml
jobs:
  base-task:
    image: myapp:latest
    environment:
      LOG_LEVEL: info
    triggers:
      manual: true
@z

@x
  nightly-report:
    extends:
      service: base-task
    command: ./generate-report.sh
    triggers:
      schedule:
        - "0 3 * * *"
```
@y
  nightly-report:
    extends:
      service: base-task
    command: ./generate-report.sh
    triggers:
      schedule:
        - "0 3 * * *"
```
@z

@x
`extends` isn't supported when deploying with `docker stack deploy`.
@y
`extends` isn't supported when deploying with `docker stack deploy`.
@z

@x
The restrictions, lookup rules, and circular reference handling in the following sections apply to both services and jobs.
@y
The restrictions, lookup rules, and circular reference handling in the following sections apply to both services and jobs.
@z

@x
#### Restrictions
@y
#### Restrictions
@z

@x
A service you pull in with `extends` can depend on other resources. Those dependencies come in two forms:
- Explicit attributes. The service lists the resource directly, using `volumes`, `networks`, `configs`, `secrets`, `links`, `volumes_from`, or `depends_on`.
- A `service:{name}` reference. The service shares another service's namespace using `ipc`, `pid`, or `network_mode`, for example `network_mode: "service:vpn"`.
@y
A service you pull in with `extends` can depend on other resources. Those dependencies come in two forms:
- Explicit attributes. The service lists the resource directly, using `volumes`, `networks`, `configs`, `secrets`, `links`, `volumes_from`, or `depends_on`.
- A `service:{name}` reference. The service shares another service's namespace using `ipc`, `pid`, or `network_mode`, for example `network_mode: "service:vpn"`.
@z

@x
Compose does not automatically import these referenced resources into the extended Compose file. It is your responsibility to ensure all required resources are explicitly declared in the Compose file that relies on extends.
@y
Compose does not automatically import these referenced resources into the extended Compose file. It is your responsibility to ensure all required resources are explicitly declared in the Compose file that relies on extends.
@z

@x
Circular references with `extends` are not supported, Compose returns an error when one is detected.
@y
Circular references with `extends` are not supported, Compose returns an error when one is detected.
@z

@x
#### Finding referenced service
@y
#### Finding referenced service
@z

@x
`file` value can be:
@y
`file` value can be:
@z

@x
- Omitted.
  This indicates that another service within the same Compose file is being referenced.
- File path, which can be either:
  - Relative path. This path is considered as relative to the location of the main Compose
    file.
  - Absolute path.
@y
- Omitted.
  This indicates that another service within the same Compose file is being referenced.
- File path, which can be either:
  - Relative path. This path is considered as relative to the location of the main Compose
    file.
  - Absolute path.
@z

@x
A service denoted by `service` must be present in the identified referenced Compose file.
Compose returns an error if:
@y
A service denoted by `service` must be present in the identified referenced Compose file.
Compose returns an error if:
@z

@x
- The service denoted by `service` is not found.
- The Compose file denoted by `file` is not found.
@y
- The service denoted by `service` is not found.
- The Compose file denoted by `file` is not found.
@z

@x
#### Merging service definitions
@y
#### Merging service definitions
@z

@x
Two service definitions, the main one in the current Compose file and the referenced one
specified by `extends`, are merged in the following way:
@y
Two service definitions, the main one in the current Compose file and the referenced one
specified by `extends`, are merged in the following way:
@z

@x
- Mappings: Keys in mappings of the main service definition override keys in mappings
  of the referenced service definition. Keys that aren't overridden are included as is.
- Sequences: Items are combined together into a new sequence. The order of elements is
  preserved with the referenced items coming first and main items after.
- Scalars: Keys in the main service definition take precedence over keys in the
  referenced one.
@y
- Mappings: Keys in mappings of the main service definition override keys in mappings
  of the referenced service definition. Keys that aren't overridden are included as is.
- Sequences: Items are combined together into a new sequence. The order of elements is
  preserved with the referenced items coming first and main items after.
- Scalars: Keys in the main service definition take precedence over keys in the
  referenced one.
@z

@x
##### Mappings
@y
##### Mappings
@z

@x
The following keys should be treated as mappings: `annotations`, `build.args`, `build.labels`,
`build.extra_hosts`, `deploy.labels`, `deploy.update_config`, `deploy.rollback_config`,
`deploy.restart_policy`, `deploy.resources.limits`, `environment`, `healthcheck`,
`labels`, `logging.options`, `sysctls`, `storage_opt`, `extra_hosts`, `ulimits`.
@y
The following keys should be treated as mappings: `annotations`, `build.args`, `build.labels`,
`build.extra_hosts`, `deploy.labels`, `deploy.update_config`, `deploy.rollback_config`,
`deploy.restart_policy`, `deploy.resources.limits`, `environment`, `healthcheck`,
`labels`, `logging.options`, `sysctls`, `storage_opt`, `extra_hosts`, `ulimits`.
@z

@x
One exception that applies to `healthcheck` is that the main mapping cannot specify
`disable: true` unless the referenced mapping also specifies `disable: true`. Compose returns an error in this case.
For example, the following input:
@y
One exception that applies to `healthcheck` is that the main mapping cannot specify
`disable: true` unless the referenced mapping also specifies `disable: true`. Compose returns an error in this case.
For example, the following input:
@z

@x
```yaml
services:
  common:
    image: busybox
    environment:
      TZ: utc
      PORT: 80
  cli:
    extends:
      service: common
    environment:
      PORT: 8080
```
@y
```yaml
services:
  common:
    image: busybox
    environment:
      TZ: utc
      PORT: 80
  cli:
    extends:
      service: common
    environment:
      PORT: 8080
```
@z

@x
Produces the following configuration for the `cli` service. The same output is
produced if array syntax is used.
@y
Produces the following configuration for the `cli` service. The same output is
produced if array syntax is used.
@z

@x
```yaml
environment:
  PORT: 8080
  TZ: utc
image: busybox
```
@y
```yaml
environment:
  PORT: 8080
  TZ: utc
image: busybox
```
@z

@x
Items under `blkio_config.device_read_bps`, `blkio_config.device_read_iops`,
`blkio_config.device_write_bps`, `blkio_config.device_write_iops`, `devices` and
`volumes` are also treated as mappings where key is the target path inside the
container.
@y
Items under `blkio_config.device_read_bps`, `blkio_config.device_read_iops`,
`blkio_config.device_write_bps`, `blkio_config.device_write_iops`, `devices` and
`volumes` are also treated as mappings where key is the target path inside the
container.
@z

@x
For example, the following input:
@y
For example, the following input:
@z

@x
```yaml
services:
  common:
    image: busybox
    volumes:
      - common-volume:/var/lib/backup/data:rw
  cli:
    extends:
      service: common
    volumes:
      - cli-volume:/var/lib/backup/data:ro
```
@y
```yaml
services:
  common:
    image: busybox
    volumes:
      - common-volume:/var/lib/backup/data:rw
  cli:
    extends:
      service: common
    volumes:
      - cli-volume:/var/lib/backup/data:ro
```
@z

@x
Produces the following configuration for the `cli` service. Note that the mounted path
now points to the new volume name and `ro` flag was applied.
@y
Produces the following configuration for the `cli` service. Note that the mounted path
now points to the new volume name and `ro` flag was applied.
@z

@x
```yaml
image: busybox
volumes:
- cli-volume:/var/lib/backup/data:ro
```
@y
```yaml
image: busybox
volumes:
- cli-volume:/var/lib/backup/data:ro
```
@z

@x
If the referenced service definition contains `extends` mapping, the items under it
are copied into the new merged definition. The merging process is then kicked
off again until no `extends` keys are remaining.
@y
If the referenced service definition contains `extends` mapping, the items under it
are copied into the new merged definition. The merging process is then kicked
off again until no `extends` keys are remaining.
@z

@x
For example, the following input:
@y
For example, the following input:
@z

@x
```yaml
services:
  base:
    image: busybox
    user: root
  common:
    image: busybox
    extends:
      service: base
  cli:
    extends:
      service: common
```
@y
```yaml
services:
  base:
    image: busybox
    user: root
  common:
    image: busybox
    extends:
      service: base
  cli:
    extends:
      service: common
```
@z

@x
Produces the following configuration for the `cli` service. Here, `cli` services
gets `user` key from `common` service, which in turn gets this key from `base`
service.
@y
Produces the following configuration for the `cli` service. Here, `cli` services
gets `user` key from `common` service, which in turn gets this key from `base`
service.
@z

@x
```yaml
image: busybox
user: root
```
@y
```yaml
image: busybox
user: root
```
@z

@x
##### Sequences
@y
##### Sequences
@z

@x
The following keys should be treated as sequences: `cap_add`, `cap_drop`, `configs`,
`deploy.placement.constraints`, `deploy.placement.preferences`,
`deploy.reservations.generic_resources`, `device_cgroup_rules`, `expose`,
`external_links`, `ports`, `secrets`, `security_opt`.
Any duplicates resulting from the merge are removed so that the sequence only
contains unique elements.
@y
The following keys should be treated as sequences: `cap_add`, `cap_drop`, `configs`,
`deploy.placement.constraints`, `deploy.placement.preferences`,
`deploy.reservations.generic_resources`, `device_cgroup_rules`, `expose`,
`external_links`, `ports`, `secrets`, `security_opt`.
Any duplicates resulting from the merge are removed so that the sequence only
contains unique elements.
@z

@x
For example, the following input:
@y
For example, the following input:
@z

@x
```yaml
services:
  common:
    image: busybox
    security_opt:
      - label=role:ROLE
  cli:
    extends:
      service: common
    security_opt:
      - label=user:USER
```
@y
```yaml
services:
  common:
    image: busybox
    security_opt:
      - label=role:ROLE
  cli:
    extends:
      service: common
    security_opt:
      - label=user:USER
```
@z

@x
Produces the following configuration for the `cli` service.
@y
Produces the following configuration for the `cli` service.
@z

@x
```yaml
image: busybox
security_opt:
- label=role:ROLE
- label=user:USER
```
@y
```yaml
image: busybox
security_opt:
- label=role:ROLE
- label=user:USER
```
@z

@x
In case list syntax is used, the following keys should also be treated as sequences:
`dns`, `dns_search`, `env_file`, `tmpfs`. Unlike sequence fields mentioned previously,
duplicates resulting from the merge are not removed.
@y
In case list syntax is used, the following keys should also be treated as sequences:
`dns`, `dns_search`, `env_file`, `tmpfs`. Unlike sequence fields mentioned previously,
duplicates resulting from the merge are not removed.
@z

@x
##### Scalars
@y
##### Scalars
@z

@x
Any other allowed keys in the service definition should be treated as scalars.
@y
Any other allowed keys in the service definition should be treated as scalars.
@z

@x
### `healthcheck`
@y
### `healthcheck`
@z

@x
{{% include "compose/services-healthcheck.md" %}}
@y
{{% include "compose/services-healthcheck.md" %}}
@z

@x
For more information on `HEALTHCHECK`, see the [Dockerfile reference](/reference/dockerfile.md#healthcheck).
@y
For more information on `HEALTHCHECK`, see the [Dockerfile reference](/reference/dockerfile.md#healthcheck).
@z

@x
```yml
healthcheck:
  test: ["CMD", "curl", "-f", "http://localhost"]
  interval: 1m30s
  timeout: 10s
  retries: 3
  start_period: 40s
  start_interval: 5s
```
@y
```yml
healthcheck:
  test: ["CMD", "curl", "-f", "http://localhost"]
  interval: 1m30s
  timeout: 10s
  retries: 3
  start_period: 40s
  start_interval: 5s
```
@z

@x
`interval`, `timeout`, `start_period`, and `start_interval` are [specified as durations](extension.md#specifying-durations).
@y
`interval`, `timeout`, `start_period`, and `start_interval` are [specified as durations](extension.md#specifying-durations).
@z

@x
`test` defines the command Compose runs to check container health. It can be
either a string or a list. If it's a list, the first item must be either `NONE`, `CMD` or `CMD-SHELL`.
If it's a string, it's equivalent to specifying `CMD-SHELL` followed by that string.
@y
`test` defines the command Compose runs to check container health. It can be
either a string or a list. If it's a list, the first item must be either `NONE`, `CMD` or `CMD-SHELL`.
If it's a string, it's equivalent to specifying `CMD-SHELL` followed by that string.
@z

@x
```yml
# Hit the local web app
test: ["CMD", "curl", "-f", "http://localhost"]
```
@y
```yml
# Hit the local web app
test: ["CMD", "curl", "-f", "http://localhost"]
```
@z

@x
Using `CMD-SHELL` runs the command configured as a string using the container's default shell
(`/bin/sh` for Linux). Both of the following forms are equivalent:
@y
Using `CMD-SHELL` runs the command configured as a string using the container's default shell
(`/bin/sh` for Linux). Both of the following forms are equivalent:
@z

@x
```yml
test: ["CMD-SHELL", "curl -f http://localhost || exit 1"]
```
@y
```yml
test: ["CMD-SHELL", "curl -f http://localhost || exit 1"]
```
@z

@x
```yml
test: curl -f https://localhost || exit 1
```
@y
```yml
test: curl -f https://localhost || exit 1
```
@z

@x
`NONE` disables the healthcheck, and is mostly useful to disable the Healthcheck Dockerfile instruction set by the service's Docker image. Alternatively,
the healthcheck set by the image can be disabled by setting `disable: true`:
@y
`NONE` disables the healthcheck, and is mostly useful to disable the Healthcheck Dockerfile instruction set by the service's Docker image. Alternatively,
the healthcheck set by the image can be disabled by setting `disable: true`:
@z

@x
```yml
healthcheck:
  disable: true
```
@y
```yml
healthcheck:
  disable: true
```
@z

@x
### `ports`
@y
### `ports`
@z

@x
{{% include "compose/services-ports.md" %}}
@y
{{% include "compose/services-ports.md" %}}
@z

@x
> [!NOTE]
>
> Port mapping must not be used with `network_mode: host`. Doing so causes a runtime error because `network_mode: host` already exposes container ports directly to the host network, so port mapping isn’t needed.
@y
> [!NOTE]
>
> Port mapping must not be used with `network_mode: host`. Doing so causes a runtime error because `network_mode: host` already exposes container ports directly to the host network, so port mapping isn’t needed.
@z

@x
#### Short syntax
@y
#### Short syntax
@z

@x
The short syntax is a colon-separated string to set the host IP, host port, and container port
in the form:
@y
The short syntax is a colon-separated string to set the host IP, host port, and container port
in the form:
@z

@x
`[HOST:]CONTAINER[/PROTOCOL]` where:
@y
`[HOST:]CONTAINER[/PROTOCOL]` where:
@z

@x
- `HOST` is `[IP:](port | range)` (optional). If it is not set, it binds to all network interfaces (`0.0.0.0`).
- `CONTAINER` is `port | range`.
- `PROTOCOL` restricts ports to a specified protocol either `tcp` or `udp`(optional). Default is `tcp`.
@y
- `HOST` is `[IP:](port | range)` (optional). If it is not set, it binds to all network interfaces (`0.0.0.0`).
- `CONTAINER` is `port | range`.
- `PROTOCOL` restricts ports to a specified protocol either `tcp` or `udp`(optional). Default is `tcp`.
@z

@x
> [!WARNING]
>
> If you do not specify a host IP (such as `127.0.0.1`), Docker binds to all interfaces (`0.0.0.0`), bypassing host firewall rules. This can expose the container directly to the internet if the host has a public IP address. For more information, see [Port publishing and mapping](/manuals/engine/network/port-publishing.md).
@y
> [!WARNING]
>
> If you do not specify a host IP (such as `127.0.0.1`), Docker binds to all interfaces (`0.0.0.0`), bypassing host firewall rules. This can expose the container directly to the internet if the host has a public IP address. For more information, see [Port publishing and mapping](/manuals/engine/network/port-publishing.md).
@z

@x
Ports can be either a single value or a range. `HOST` and `CONTAINER` must use equivalent ranges.
@y
Ports can be either a single value or a range. `HOST` and `CONTAINER` must use equivalent ranges.
@z

@x
You can either specify both ports (`HOST:CONTAINER`), or just the container port. In the latter case,
the container runtime automatically allocates any unassigned port of the host.
@y
You can either specify both ports (`HOST:CONTAINER`), or just the container port. In the latter case,
the container runtime automatically allocates any unassigned port of the host.
@z

@x
`HOST:CONTAINER` should always be specified as a (quoted) string, to avoid conflicts
with [YAML base-60 float](https://yaml.org/type/float.html).
@y
`HOST:CONTAINER` should always be specified as a (quoted) string, to avoid conflicts
with [YAML base-60 float](https://yaml.org/type/float.html).
@z

@x
IPv6 addresses can be enclosed in square brackets.
@y
IPv6 addresses can be enclosed in square brackets.
@z

@x
Examples:
@y
Examples:
@z

@x
```yml
ports:
  - "3000"
  - "3000-3005"
  - "8000:8000"
  - "9090-9091:8080-8081"
  - "49100:22"
  - "8000-9000:80"
  - "127.0.0.1:8001:8001"
  - "127.0.0.1:5000-5010:5000-5010"
  - "::1:6000:6000"
  - "[::1]:6001:6001"
  - "6060:6060/udp"
```
@y
```yml
ports:
  - "3000"
  - "3000-3005"
  - "8000:8000"
  - "9090-9091:8080-8081"
  - "49100:22"
  - "8000-9000:80"
  - "127.0.0.1:8001:8001"
  - "127.0.0.1:5000-5010:5000-5010"
  - "::1:6000:6000"
  - "[::1]:6001:6001"
  - "6060:6060/udp"
```
@z

@x
> [!NOTE]
>
> If host IP mapping is not supported by a container engine, Compose rejects
> the Compose file and ignores the specified host IP.
@y
> [!NOTE]
>
> If host IP mapping is not supported by a container engine, Compose rejects
> the Compose file and ignores the specified host IP.
@z

@x
#### Long syntax
@y
#### Long syntax
@z

@x
The long form syntax lets you configure additional fields that can't be
expressed in the short form.
@y
The long form syntax lets you configure additional fields that can't be
expressed in the short form.
@z

@x
- `target`: The container port.
- `published`: The publicly exposed port. It is defined as a string and can be set as a range using syntax `start-end`. It means the actual port is assigned a remaining available port, within the set range.
- `host_ip`: The host IP mapping. If it is not set, it binds to all network interfaces (`0.0.0.0`).
- `protocol`: The port protocol (`tcp` or `udp`). Defaults to `tcp`.
- `app_protocol`: The application protocol (TCP/IP level 4 / OSI level 7) this port is used for. This is optional and can be used as a hint for Compose to offer richer behavior for protocols that it understands.
- `mode`: Specifies how the port is published in a Swarm setup. If set to `host`, it publishes the port on every node in Swarm. If set to `ingress`, it allows load balancing across the nodes in Swarm. Defaults to `ingress`.
- `name`: A human-readable name for the port, used to document its usage within the service.
@y
- `target`: The container port.
- `published`: The publicly exposed port. It is defined as a string and can be set as a range using syntax `start-end`. It means the actual port is assigned a remaining available port, within the set range.
- `host_ip`: The host IP mapping. If it is not set, it binds to all network interfaces (`0.0.0.0`).
- `protocol`: The port protocol (`tcp` or `udp`). Defaults to `tcp`.
- `app_protocol`: The application protocol (TCP/IP level 4 / OSI level 7) this port is used for. This is optional and can be used as a hint for Compose to offer richer behavior for protocols that it understands.
- `mode`: Specifies how the port is published in a Swarm setup. If set to `host`, it publishes the port on every node in Swarm. If set to `ingress`, it allows load balancing across the nodes in Swarm. Defaults to `ingress`.
- `name`: A human-readable name for the port, used to document its usage within the service.
@z

@x
```yml
ports:
  - name: web
    target: 80
    host_ip: 127.0.0.1
    published: "8080"
    protocol: tcp
    app_protocol: http
    mode: host
@y
```yml
ports:
  - name: web
    target: 80
    host_ip: 127.0.0.1
    published: "8080"
    protocol: tcp
    app_protocol: http
    mode: host
@z

@x
  - name: web-secured
    target: 443
    host_ip: 127.0.0.1
    published: "8083-9000"
    protocol: tcp
    app_protocol: https
    mode: host
```
@y
  - name: web-secured
    target: 443
    host_ip: 127.0.0.1
    published: "8083-9000"
    protocol: tcp
    app_protocol: https
    mode: host
```
@z

@x
### `profiles`
@y
### `profiles`
@z

@x
`profiles` defines a list of named profiles for the service or job to be enabled under. A service or job with `profiles` is enabled only when at least one of its profiles is active, unless you name it in a command such as `docker compose run`. In that case, Compose activates its profiles.
@y
`profiles` defines a list of named profiles for the service or job to be enabled under. A service or job with `profiles` is enabled only when at least one of its profiles is active, unless you name it in a command such as `docker compose run`. In that case, Compose activates its profiles.
@z

@x
If present, `profiles` follow the regex format of `[a-zA-Z0-9][a-zA-Z0-9_.-]+`.
@y
If present, `profiles` follow the regex format of `[a-zA-Z0-9][a-zA-Z0-9_.-]+`.
@z

@x
```yaml
services:
  frontend:
    image: frontend
    profiles: ["frontend"]
@y
```yaml
services:
  frontend:
    image: frontend
    profiles: ["frontend"]
@z

@x
  phpmyadmin:
    image: phpmyadmin
    depends_on:
      - db
    profiles:
      - debug
```
@y
  phpmyadmin:
    image: phpmyadmin
    depends_on:
      - db
    profiles:
      - debug
```
@z

@x
For more information, see [Profiles](profiles.md) and [Using profiles with Compose](/manuals/compose/how-tos/profiles.md).
@y
For more information, see [Profiles](profiles.md) and [Using profiles with Compose](/manuals/compose/how-tos/profiles.md).
@z

@x
### `stdin_open`
@y
### `stdin_open`
@z

@x
`stdin_open` configures a service's container to run with an allocated stdin. This is the same as running a container with the
`-i` flag. For more information, see [Keep stdin open](/reference/cli/docker/container/run/#interactive).
@y
`stdin_open` configures a service's container to run with an allocated stdin. This is the same as running a container with the
`-i` flag. For more information, see [Keep stdin open](__SUBDIR__/reference/cli/docker/container/run/#interactive).
@z

@x
Supported values are `true` or `false`.
@y
Supported values are `true` or `false`.
@z

@x
### `tty`
@y
### `tty`
@z

@x
`tty` configures a service's container to run with a TTY. This is the same as running a container with the
`-t` or `--tty` flag. For more information, see [Allocate a pseudo-TTY](/reference/cli/docker/container/run/#tty).
@y
`tty` configures a service's container to run with a TTY. This is the same as running a container with the
`-t` or `--tty` flag. For more information, see [Allocate a pseudo-TTY](__SUBDIR__/reference/cli/docker/container/run/#tty).
@z

@x
Supported values are `true` or `false`.
@y
Supported values are `true` or `false`.
@z
