%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

% __SUBDIR__ 対応

@x
title: Docker Sandboxes REST API
linkTitle: REST API
description: Call the Sandboxes REST API over the local daemon socket or the Cloud endpoint.
keywords: Docker Sandboxes, REST API, HTTP API, OpenAPI, curl
@y
title: Docker Sandboxes REST API
linkTitle: REST API
description: Call the Sandboxes REST API over the local daemon socket or the Cloud endpoint.
keywords: Docker Sandboxes, REST API, HTTP API, OpenAPI, curl
@z

@x
Create a sandbox, run a command, and read its output from any HTTP client.
Those requests use the same `/v0` paths on your machine and in Cloud.
The `/v0` API is experimental and may introduce breaking changes.
@y
Create a sandbox, run a command, and read its output from any HTTP client.
Those requests use the same `/v0` paths on your machine and in Cloud.
The `/v0` API is experimental and may introduce breaking changes.
@z

@x
## Make your first request
@y
## Make your first request
@z

@x
Try the [REST API quickstart](get-started.md) to run `echo` in a disposable local
sandbox. To work with Cloud sandboxes,
[get a bearer token](../authentication.md#http-api) and send requests to
`https://public-api.docker.com`.
@y
Try the [REST API quickstart](get-started.md) to run `echo` in a disposable local
sandbox. To work with Cloud sandboxes,
[get a bearer token](../authentication.md#http-api) and send requests to
`https://public-api.docker.com`.
@z

@x
## Look up an endpoint
@y
## Look up an endpoint
@z

@x
Find request fields, response schemas, and the OpenAPI download in the
[API reference](/reference/api/sandboxes/latest/). Check
[feature availability](../cloud-vs-local.md) for operations that depend on
where the sandbox runs.
@y
Find request fields, response schemas, and the OpenAPI download in the
[API reference](__SUBDIR__/reference/api/sandboxes/latest/). Check
[feature availability](../cloud-vs-local.md) for operations that depend on
where the sandbox runs.
@z

@x
If your integration uses the deprecated Sandboxes API, see the
[legacy API reference](/reference/api/sandboxes/legacy/).
@y
If your integration uses the deprecated Sandboxes API, see the
[legacy API reference](__SUBDIR__/reference/api/sandboxes/legacy/).
@z
