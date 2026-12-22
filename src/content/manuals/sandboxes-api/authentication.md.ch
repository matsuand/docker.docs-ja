%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

% __SUBDIR__ 対応

@x
title: Authenticate to Docker Sandboxes
linkTitle: Cloud authentication
description: Authenticate to Docker Cloud Sandboxes with a personal access token or use your Docker sign-in from inside a sandbox.
keywords: Docker Sandboxes, authentication, bearer token, Go SDK, TypeScript SDK
@y
title: Authenticate to Docker Sandboxes
linkTitle: Cloud authentication
description: Authenticate to Docker Cloud Sandboxes with a personal access token or use your Docker sign-in from inside a sandbox.
keywords: Docker Sandboxes, authentication, bearer token, Go SDK, TypeScript SDK
@z

@x
You need a Docker account with [Cloud access enabled](/manuals/sandboxes-web/signup.md#activate-cloud-access).
You can authenticate your application with a personal access token (PAT).
If you're developing [inside a sandbox](#access-the-cloud-api-from-a-sandbox),
you can use your host's Docker sign-in instead.
@y
You need a Docker account with [Cloud access enabled](/manuals/sandboxes-web/signup.md#activate-cloud-access).
You can authenticate your application with a personal access token (PAT).
If you're developing [inside a sandbox](#access-the-cloud-api-from-a-sandbox),
you can use your host's Docker sign-in instead.
@z

@x
## Authenticate with a personal access token
@y
## Authenticate with a personal access token
@z

@x
[Create a PAT](/manuals/security/access-tokens/personal-access-tokens.md) with
**Allow Cloud Sandboxes access** selected (`sandbox:use`). To resolve kits,
including when you create a sandbox in the SDK quickstart, also select
**Repo Read-only** under **Repository permissions**. The examples don't
require write access.
@y
[Create a PAT](/manuals/security/access-tokens/personal-access-tokens.md) with
**Allow Cloud Sandboxes access** selected (`sandbox:use`). To resolve kits,
including when you create a sandbox in the SDK quickstart, also select
**Repo Read-only** under **Repository permissions**. The examples don't
require write access.
@z

@x
Exchange the PAT for a short-lived bearer token to send with each API request.
@y
Exchange the PAT for a short-lived bearer token to send with each API request.
@z

@x
For the following examples, set the environment variable
`DOCKER_API_USERNAME` to your Docker username and `DOCKER_API_PAT` to your PAT.
In PowerShell, use `$env:DOCKER_API_USERNAME` and `$env:DOCKER_API_PAT`.
@y
For the following examples, set the environment variable
`DOCKER_API_USERNAME` to your Docker username and `DOCKER_API_PAT` to your PAT.
In PowerShell, use `$env:DOCKER_API_USERNAME` and `$env:DOCKER_API_PAT`.
@z

@x
<span id="go-sdk"></span>
@y
<span id="go-sdk"></span>
@z

@x
### SDK
@y
### SDK
@z

@x
{{< tabs group="sandboxes-sdk" persist=true >}}
{{< tab name="Go" >}}
@y
{{< tabs group="sandboxes-sdk" persist=true >}}
{{< tab name="Go" >}}
@z

@x
Create a Cloud client with `sandbox.PATAuth`. The client exchanges your PAT for
a bearer token and refreshes it as needed.
@y
Create a Cloud client with `sandbox.PATAuth`. The client exchanges your PAT for
a bearer token and refreshes it as needed.
@z

@x
```go
client, err := sandbox.NewCloudClient(sandbox.PATAuth(
    os.Getenv("DOCKER_API_USERNAME"),
    os.Getenv("DOCKER_API_PAT"),
))
```
@y
```go
client, err := sandbox.NewCloudClient(sandbox.PATAuth(
    os.Getenv("DOCKER_API_USERNAME"),
    os.Getenv("DOCKER_API_PAT"),
))
```
@z

@x
If you already have a bearer token, pass
`sandbox.TokenAuth(sandbox.StaticToken(token))` to `NewCloudClient`.
For a token that needs refreshing, provide a renewing token source to `TokenAuth`.
@y
If you already have a bearer token, pass
`sandbox.TokenAuth(sandbox.StaticToken(token))` to `NewCloudClient`.
For a token that needs refreshing, provide a renewing token source to `TokenAuth`.
@z

@x
{{< /tab >}}
{{< tab name="TypeScript" >}}
@y
{{< /tab >}}
{{< tab name="TypeScript" >}}
@z

@x
Pass your username and PAT to `Client.cloud`. The SDK exchanges the PAT
for a bearer token.
@y
Pass your username and PAT to `Client.cloud`. The SDK exchanges the PAT
for a bearer token.
@z

@x
```typescript
import { Client } from "@docker/sandbox-sdk";
@y
```typescript
import { Client } from "@docker/sandbox-sdk";
@z

@x
const username = process.env.DOCKER_API_USERNAME;
const pat = process.env.DOCKER_API_PAT;
@y
const username = process.env.DOCKER_API_USERNAME;
const pat = process.env.DOCKER_API_PAT;
@z

@x
if (!username || !pat) {
  throw new Error("Set DOCKER_API_USERNAME and DOCKER_API_PAT");
}
@y
if (!username || !pat) {
  throw new Error("Set DOCKER_API_USERNAME and DOCKER_API_PAT");
}
@z

@x
const client = Client.cloud({ username, pat });
```
@y
const client = Client.cloud({ username, pat });
```
@z

@x
If you already have a bearer token, use `Client.cloud({ token })`.
@y
If you already have a bearer token, use `Client.cloud({ token })`.
@z

@x
{{< /tab >}}
{{< /tabs >}}
@y
{{< /tab >}}
{{< /tabs >}}
@z

@x
### HTTP API
@y
### HTTP API
@z

@x
Exchange your PAT for a bearer token using Docker Hub's
[Create access token endpoint](/reference/api/hub/latest/operations/AuthCreateAccessToken/).
Send your username as `identifier` and your PAT as `secret`.
@y
Exchange your PAT for a bearer token using Docker Hub's
[Create access token endpoint](__SUBDIR__/reference/api/hub/latest/operations/AuthCreateAccessToken/).
Send your username as `identifier` and your PAT as `secret`.
@z

@x
The response contains the bearer token in `access_token`. Send it in the
`Authorization` header of each request to `https://public-api.docker.com`.
When the bearer token expires, repeat the exchange with your PAT.
@y
The response contains the bearer token in `access_token`. Send it in the
`Authorization` header of each request to `https://public-api.docker.com`.
When the bearer token expires, repeat the exchange with your PAT.
@z

@x
{{< tabs group="sandboxes-os" >}}
{{< tab name="macOS and Linux" >}}
@y
{{< tabs group="sandboxes-os" >}}
{{< tab name="macOS and Linux" >}}
@z

@x
This example uses curl 8.3 or later to build the JSON request from environment
variables.
@y
This example uses curl 8.3 or later to build the JSON request from environment
variables.
@z

@x
```bash
curl --silent --show-error --fail-with-body \
  --variable '%DOCKER_API_USERNAME' \
  --variable '%DOCKER_API_PAT' \
  --expand-json '{
    "identifier": "{{DOCKER_API_USERNAME:json}}",
    "secret": "{{DOCKER_API_PAT:json}}"
  }' \
  https://hub.docker.com/v2/auth/token
```
@y
```bash
curl --silent --show-error --fail-with-body \
  --variable '%DOCKER_API_USERNAME' \
  --variable '%DOCKER_API_PAT' \
  --expand-json '{
    "identifier": "{{DOCKER_API_USERNAME:json}}",
    "secret": "{{DOCKER_API_PAT:json}}"
  }' \
  https://hub.docker.com/v2/auth/token
```
@z

@x
Copy the `access_token` value. Run the following command, paste the token, and
press Enter.
@y
Copy the `access_token` value. Run the following command, paste the token, and
press Enter.
@z

@x
```bash
read -rs DOCKER_API_TOKEN && export DOCKER_API_TOKEN
```
@y
```bash
read -rs DOCKER_API_TOKEN && export DOCKER_API_TOKEN
```
@z

@x
Use the token to list your Cloud sandboxes.
@y
Use the token to list your Cloud sandboxes.
@z

@x
```bash
curl -sSi -H "Authorization: Bearer $DOCKER_API_TOKEN" \
  https://public-api.docker.com/v0/sandboxes
```
@y
```bash
curl -sSi -H "Authorization: Bearer $DOCKER_API_TOKEN" \
  https://public-api.docker.com/v0/sandboxes
```
@z

@x
{{< /tab >}}
{{< tab name="Windows" >}}
@y
{{< /tab >}}
{{< tab name="Windows" >}}
@z

@x
This PowerShell example stores the bearer token in `DOCKER_API_TOKEN` without
printing it.
@y
This PowerShell example stores the bearer token in `DOCKER_API_TOKEN` without
printing it.
@z

@x
```powershell
$body = @{
    identifier = $env:DOCKER_API_USERNAME
    secret = $env:DOCKER_API_PAT
} | ConvertTo-Json
@y
```powershell
$body = @{
    identifier = $env:DOCKER_API_USERNAME
    secret = $env:DOCKER_API_PAT
} | ConvertTo-Json
@z

@x
$env:DOCKER_API_TOKEN = (Invoke-RestMethod -Method Post `
    -Uri https://hub.docker.com/v2/auth/token `
    -ContentType 'application/json' -Body $body).access_token
```
@y
$env:DOCKER_API_TOKEN = (Invoke-RestMethod -Method Post `
    -Uri https://hub.docker.com/v2/auth/token `
    -ContentType 'application/json' -Body $body).access_token
```
@z

@x
Use the token to list your Cloud sandboxes.
@y
Use the token to list your Cloud sandboxes.
@z

@x
```powershell
Invoke-RestMethod -Uri https://public-api.docker.com/v0/sandboxes `
    -Headers @{ Authorization = "Bearer $env:DOCKER_API_TOKEN" }
```
@y
```powershell
Invoke-RestMethod -Uri https://public-api.docker.com/v0/sandboxes `
    -Headers @{ Authorization = "Bearer $env:DOCKER_API_TOKEN" }
```
@z

@x
{{< /tab >}}
{{< /tabs >}}
@y
{{< /tab >}}
{{< /tabs >}}
@z

@x
For help with authentication errors, see [Troubleshooting](troubleshooting.md).
@y
For help with authentication errors, see [Troubleshooting](troubleshooting.md).
@z

@x
## Access the Cloud API from a sandbox
@y
## Access the Cloud API from a sandbox
@z

@x
The community-maintained [Sandboxes API kit](https://github.com/cdupuis/sandboxes-api-kit)
is a mixin that lets you use your host's `sbx login` session from inside a
sandbox. The sandbox proxy adds your bearer token to requests to
`public-api.docker.com`. You don't need to create a PAT or pass a token into
the sandbox.
@y
The community-maintained [Sandboxes API kit](https://github.com/cdupuis/sandboxes-api-kit)
is a mixin that lets you use your host's `sbx login` session from inside a
sandbox. The sandbox proxy adds your bearer token to requests to
`public-api.docker.com`. You don't need to create a PAT or pass a token into
the sandbox.
@z

@x
> [!IMPORTANT]
>
> Any process in the sandbox can manage Cloud sandboxes with your account's
> permissions, including creating and deleting them. Use this mixin only with
> code and agents you trust.
@y
> [!IMPORTANT]
>
> Any process in the sandbox can manage Cloud sandboxes with your account's
> permissions, including creating and deleting them. Use this mixin only with
> code and agents you trust.
@z

@x
On your host, sign in and start a shell sandbox with the mixin.
@y
On your host, sign in and start a shell sandbox with the mixin.
@z

@x
```console
$ sbx login
$ sbx run shell --kit ghcr.io/cdupuis/sandboxes-api-kit:latest
```
@y
```console
$ sbx login
$ sbx run shell --kit ghcr.io/cdupuis/sandboxes-api-kit:latest
```
@z

@x
In the sandbox shell, list your Cloud sandboxes.
@y
In the sandbox shell, list your Cloud sandboxes.
@z

@x
```console
$ curl -sS https://public-api.docker.com/v0/sandboxes
```
@y
```console
$ curl -sS https://public-api.docker.com/v0/sandboxes
```
@z

@x
If you're writing a Go application, see how the kit's
[Go example](https://github.com/cdupuis/sandboxes-api-kit/blob/main/cmd/sbxdemo/main.go)
passes a custom token source to `sandbox.TokenAuth`. The token source reads
the placeholder in `DOCKER_API_TOKEN` and leaves the expiry unset. The proxy
replaces the placeholder with your current bearer token on each request.
@y
If you're writing a Go application, see how the kit's
[Go example](https://github.com/cdupuis/sandboxes-api-kit/blob/main/cmd/sbxdemo/main.go)
passes a custom token source to `sandbox.TokenAuth`. The token source reads
the placeholder in `DOCKER_API_TOKEN` and leaves the expiry unset. The proxy
replaces the placeholder with your current bearer token on each request.
@z
