%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Profiles
description: Learn about the profiles attribute
keywords: compose, compose specification, profiles, compose file reference
@y
title: Profiles
description: Learn about the profiles attribute
keywords: compose, compose specification, profiles, compose file reference
@z

@x
Profiles let you run only the parts of your Compose application that you need for a given environment or task, such as development, testing, or debugging.
@y
Profiles let you run only the parts of your Compose application that you need for a given environment or task, such as development, testing, or debugging.
@z

@x
To use profiles, add a `profiles` attribute to a [service](services.md) or [job](jobs.md). It takes a list of profile names:
@y
To use profiles, add a `profiles` attribute to a [service](services.md) or [job](jobs.md). It takes a list of profile names:
@z

@x
- No `profiles` attribute: The service or job is always enabled.
- With `profiles`: The service or job is enabled only when at least one of its profiles is active.
@y
- No `profiles` attribute: The service or job is always enabled.
- With `profiles`: The service or job is enabled only when at least one of its profiles is active.
@z

@x
Compose ignores a service or job whose profiles are all inactive. The exception is when you name it in a command, for example `docker compose run <name>`.
@y
Compose ignores a service or job whose profiles are all inactive. The exception is when you name it in a command, for example `docker compose run <name>`.
@z

@x
Profiles only affect services and jobs. All other top-level elements, such as networks, volumes, configs, and secrets, are always active.
@y
Profiles only affect services and jobs. All other top-level elements, such as networks, volumes, configs, and secrets, are always active.
@z

@x
> [!NOTE]
>
> A service can only reference another service in an active profile.
> References made with `links`, `depends_on`, or `service:<name>` don't activate
> the profile of the service they point to, and Compose returns an error if that profile is inactive.
> A `depends_on` entry with `required: false` is ignored instead. With `extends`, the extending service
> inherits the `profiles` of the service it extends, so it is inactive when none of them is active.
@y
> [!NOTE]
>
> A service can only reference another service in an active profile.
> References made with `links`, `depends_on`, or `service:<name>` don't activate
> the profile of the service they point to, and Compose returns an error if that profile is inactive.
> A `depends_on` entry with `required: false` is ignored instead. With `extends`, the extending service
> inherits the `profiles` of the service it extends, so it is inactive when none of them is active.
@z

@x
## Illustrative example
@y
## Illustrative example
@z

@x
```yaml
services:
  web:
    image: web_image
@y
```yaml
services:
  web:
    image: web_image
@z

@x
  test_lib:
    image: test_lib_image
    profiles:
      - test
@y
  test_lib:
    image: test_lib_image
    profiles:
      - test
@z

@x
  coverage_lib:
    image: coverage_lib_image
    depends_on:
      - test_lib
    profiles:
      - test
@y
  coverage_lib:
    image: coverage_lib_image
    depends_on:
      - test_lib
    profiles:
      - test
@z

@x
  debug_lib:
    image: debug_lib_image
    depends_on:
      - test_lib
    profiles:
      - debug
```
@y
  debug_lib:
    image: debug_lib_image
    depends_on:
      - test_lib
    profiles:
      - debug
```
@z

@x
In the above example:
@y
In the above example:
@z

@x
- If the Compose application model is parsed when no profile is enabled, it only contains the `web` service.
- If the profile `test` is enabled, the model contains the services `test_lib` and `coverage_lib`, and service `web`, which is always enabled.
- If the profile `debug` is enabled, the model contains both `web` and `debug_lib` services, but not `test_lib` and `coverage_lib`,
  and as such the model is invalid regarding the `depends_on` constraint of `debug_lib`.
- If the profiles `debug` and `test` are enabled, the model contains all services; `web`, `test_lib`, `coverage_lib` and `debug_lib`.
- If Compose is executed with `test_lib` as the explicit service to run, `test_lib` and the `test` profile
  are active even if `test` profile is not enabled.
- If Compose is executed with `coverage_lib` as the explicit service to run, the service `coverage_lib` and the
  profile `test` are active and `test_lib` is pulled in by the `depends_on` constraint.
- If Compose is executed with `debug_lib` as the explicit service to run, again the model is
  invalid regarding the `depends_on` constraint of `debug_lib`, since `debug_lib` and `test_lib` have no common `profiles`
  listed.
- If Compose is executed with `debug_lib` as the explicit service to run and profile `test` is enabled,
  profile `debug` is automatically enabled and service `test_lib` is pulled in as a dependency starting both
  services `debug_lib` and `test_lib`.
@y
- If the Compose application model is parsed when no profile is enabled, it only contains the `web` service.
- If the profile `test` is enabled, the model contains the services `test_lib` and `coverage_lib`, and service `web`, which is always enabled.
- If the profile `debug` is enabled, the model contains both `web` and `debug_lib` services, but not `test_lib` and `coverage_lib`,
  and as such the model is invalid regarding the `depends_on` constraint of `debug_lib`.
- If the profiles `debug` and `test` are enabled, the model contains all services; `web`, `test_lib`, `coverage_lib` and `debug_lib`.
- If Compose is executed with `test_lib` as the explicit service to run, `test_lib` and the `test` profile
  are active even if `test` profile is not enabled.
- If Compose is executed with `coverage_lib` as the explicit service to run, the service `coverage_lib` and the
  profile `test` are active and `test_lib` is pulled in by the `depends_on` constraint.
- If Compose is executed with `debug_lib` as the explicit service to run, again the model is
  invalid regarding the `depends_on` constraint of `debug_lib`, since `debug_lib` and `test_lib` have no common `profiles`
  listed.
- If Compose is executed with `debug_lib` as the explicit service to run and profile `test` is enabled,
  profile `debug` is automatically enabled and service `test_lib` is pulled in as a dependency starting both
  services `debug_lib` and `test_lib`.
@z

@x
Learn how to use `profiles` in [Docker Compose](/manuals/compose/how-tos/profiles.md).
@y
Learn how to use `profiles` in [Docker Compose](/manuals/compose/how-tos/profiles.md).
@z
