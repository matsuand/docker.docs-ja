%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

% __SUBDIR__ 対応

@x
title: Get started with the Sandboxes REST API
linkTitle: Get started
description: Create a local sandbox, run a command, and delete it using curl or PowerShell.
keywords: Docker Sandboxes, REST API, HTTP API, curl, PowerShell, Windows, local sandbox, quickstart
@y
title: Get started with the Sandboxes REST API
linkTitle: Get started
description: Create a local sandbox, run a command, and delete it using curl or PowerShell.
keywords: Docker Sandboxes, REST API, HTTP API, curl, PowerShell, Windows, local sandbox, quickstart
@z

@x
Use the REST API to create a local sandbox, run `echo` in it, and delete it when
you finish.
@y
Use the REST API to create a local sandbox, run `echo` in it, and delete it when
you finish.
@z

@x
## Run a command locally
@y
## Run a command locally
@z

@x
[Set up the local daemon](../connect.md#local) with `sbx` v0.56.0 or later.
@y
[Set up the local daemon](../connect.md#local) with `sbx` v0.56.0 or later.
@z

@x
{{< tabs group="sandboxes-os" >}}
{{< tab name="macOS and Linux" >}}
@y
{{< tabs group="sandboxes-os" >}}
{{< tab name="macOS and Linux" >}}
@z

@x
Get the daemon's socket path.
@y
Get the daemon's socket path.
@z

@x
```bash
sbx daemon status --json
```
@y
```bash
sbx daemon status --json
```
@z

@x
Set `SANDBOX_SOCKET` to the `socket` value from the response.
@y
Set `SANDBOX_SOCKET` to the `socket` value from the response.
@z

@x
```bash
SANDBOX_SOCKET='<socket-path>'
```
@y
```bash
SANDBOX_SOCKET='<socket-path>'
```
@z

@x
1. Create the sandbox. Set `SANDBOX_ID` to the `id` in the response body.
   If the API returns `202`, wait for the sandbox to be ready.
   [Poll the operation](/reference/api/sandboxes/latest/operations/getOperation/)
   at the URL in the `Location` header until its status is `succeeded`.
@y
1. Create the sandbox. Set `SANDBOX_ID` to the `id` in the response body.
   If the API returns `202`, wait for the sandbox to be ready.
   [Poll the operation](__SUBDIR__/reference/api/sandboxes/latest/operations/getOperation/)
   at the URL in the `Location` header until its status is `succeeded`.
@z

@x
   ```bash
   curl -sSi --unix-socket "$SANDBOX_SOCKET" \
     -H 'Content-Type: application/json' -d '{}' http://localhost/v0/sandboxes
   ```
@y
   ```bash
   curl -sSi --unix-socket "$SANDBOX_SOCKET" \
     -H 'Content-Type: application/json' -d '{}' http://localhost/v0/sandboxes
   ```
@z

@x
2. Run `echo` in the sandbox you created. Look for an `exit_code` of `0`
   in the response. The `stdout` field contains `hello world` and a newline
   encoded in Base64.
@y
2. Run `echo` in the sandbox you created. Look for an `exit_code` of `0`
   in the response. The `stdout` field contains `hello world` and a newline
   encoded in Base64.
@z

@x
   ```bash
   curl -sSi --unix-socket "$SANDBOX_SOCKET" \
     -H 'Content-Type: application/json' -d '{"cmd":["echo","hello world"]}' \
     "http://localhost/v0/sandboxes/$SANDBOX_ID/exec"
   ```
@y
   ```bash
   curl -sSi --unix-socket "$SANDBOX_SOCKET" \
     -H 'Content-Type: application/json' -d '{"cmd":["echo","hello world"]}' \
     "http://localhost/v0/sandboxes/$SANDBOX_ID/exec"
   ```
@z

@x
3. Delete the sandbox. If you get `202`, [wait for the operation](/reference/api/sandboxes/latest/operations/getOperation/)
   in the new `Location` header.
@y
3. Delete the sandbox. If you get `202`, [wait for the operation](__SUBDIR__/reference/api/sandboxes/latest/operations/getOperation/)
   in the new `Location` header.
@z

@x
   ```bash
   curl -sSi --unix-socket "$SANDBOX_SOCKET" \
     -X DELETE "http://localhost/v0/sandboxes/$SANDBOX_ID?force=true"
   ```
@y
   ```bash
   curl -sSi --unix-socket "$SANDBOX_SOCKET" \
     -X DELETE "http://localhost/v0/sandboxes/$SANDBOX_ID?force=true"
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
On Windows, the local daemon listens on a named pipe. Open
[PowerShell 7.4 or later](https://learn.microsoft.com/powershell/scripting/install/install-powershell)
and define this helper to send HTTP requests over the pipe.
@y
On Windows, the local daemon listens on a named pipe. Open
[PowerShell 7.4 or later](https://learn.microsoft.com/powershell/scripting/install/install-powershell)
and define this helper to send HTTP requests over the pipe.
@z

@x
```powershell
$socket = (sbx daemon status --json | ConvertFrom-Json).socket
$pipeName = ($socket -split '[/\\]')[-1]
@y
```powershell
$socket = (sbx daemon status --json | ConvertFrom-Json).socket
$pipeName = ($socket -split '[/\\]')[-1]
@z

@x
Add-Type -TypeDefinition @'
using System.IO.Pipes;
using System.Net.Http;
using System.Security.Principal;
@y
Add-Type -TypeDefinition @'
using System.IO.Pipes;
using System.Net.Http;
using System.Security.Principal;
@z

@x
public static class SandboxPipeHttp {
    public static HttpClient Create(string name) {
        var handler = new SocketsHttpHandler { UseProxy = false, AllowAutoRedirect = false };
        handler.ConnectCallback = async (_, token) => {
            var pipe = new NamedPipeClientStream(".", name, PipeDirection.InOut,
                PipeOptions.Asynchronous, TokenImpersonationLevel.Identification);
            try {
                await pipe.ConnectAsync(5000, token);
                return pipe;
            } catch {
                pipe.Dispose();
                throw;
            }
        };
        return new HttpClient(handler) { BaseAddress = new System.Uri("http://localhost") };
    }
}
'@
@y
public static class SandboxPipeHttp {
    public static HttpClient Create(string name) {
        var handler = new SocketsHttpHandler { UseProxy = false, AllowAutoRedirect = false };
        handler.ConnectCallback = async (_, token) => {
            var pipe = new NamedPipeClientStream(".", name, PipeDirection.InOut,
                PipeOptions.Asynchronous, TokenImpersonationLevel.Identification);
            try {
                await pipe.ConnectAsync(5000, token);
                return pipe;
            } catch {
                pipe.Dispose();
                throw;
            }
        };
        return new HttpClient(handler) { BaseAddress = new System.Uri("http://localhost") };
    }
}
'@
@z

@x
$sandboxHttp = [SandboxPipeHttp]::Create($pipeName)
@y
$sandboxHttp = [SandboxPipeHttp]::Create($pipeName)
@z

@x
function Invoke-Sandbox([string]$Method, [uri]$Path, [string]$Body) {
    $request = [Net.Http.HttpRequestMessage]::new($Method, $Path)
    if ($Body) {
        $request.Content = [Net.Http.StringContent]::new($Body, [Text.Encoding]::UTF8, 'application/json')
    }
    try {
        $response = $sandboxHttp.SendAsync($request).GetAwaiter().GetResult()
        try {
            [pscustomobject]@{
                StatusCode = [int]$response.StatusCode
                Location = $response.Headers.Location
                Body = $response.Content.ReadAsStringAsync().GetAwaiter().GetResult()
            }
        } finally {
            $response.Dispose()
        }
    } finally {
        $request.Dispose()
    }
}
```
@y
function Invoke-Sandbox([string]$Method, [uri]$Path, [string]$Body) {
    $request = [Net.Http.HttpRequestMessage]::new($Method, $Path)
    if ($Body) {
        $request.Content = [Net.Http.StringContent]::new($Body, [Text.Encoding]::UTF8, 'application/json')
    }
    try {
        $response = $sandboxHttp.SendAsync($request).GetAwaiter().GetResult()
        try {
            [pscustomobject]@{
                StatusCode = [int]$response.StatusCode
                Location = $response.Headers.Location
                Body = $response.Content.ReadAsStringAsync().GetAwaiter().GetResult()
            }
        } finally {
            $response.Dispose()
        }
    } finally {
        $request.Dispose()
    }
}
```
@z

@x
1. Create a sandbox and save its ID. If the status code is `202`,
   [poll the operation](/reference/api/sandboxes/latest/operations/getOperation/)
   with `Invoke-Sandbox GET $created.Location` until the response body shows a
   status of `succeeded`.
@y
1. Create a sandbox and save its ID. If the status code is `202`,
   [poll the operation](__SUBDIR__/reference/api/sandboxes/latest/operations/getOperation/)
   with `Invoke-Sandbox GET $created.Location` until the response body shows a
   status of `succeeded`.
@z

@x
   ```powershell
   $created = Invoke-Sandbox POST /v0/sandboxes '{}'
   $created
   $sandboxId = ($created.Body | ConvertFrom-Json).id
   ```
@y
   ```powershell
   $created = Invoke-Sandbox POST /v0/sandboxes '{}'
   $created
   $sandboxId = ($created.Body | ConvertFrom-Json).id
   ```
@z

@x
2. Run `echo` in the sandbox. Look for an `exit_code` of `0` in the response.
   The `stdout` field contains `hello world` and a newline encoded in Base64.
@y
2. Run `echo` in the sandbox. Look for an `exit_code` of `0` in the response.
   The `stdout` field contains `hello world` and a newline encoded in Base64.
@z

@x
   ```powershell
   $result = Invoke-Sandbox POST "/v0/sandboxes/$sandboxId/exec" '{"cmd":["echo","hello world"]}'
   $result.Body
   ```
@y
   ```powershell
   $result = Invoke-Sandbox POST "/v0/sandboxes/$sandboxId/exec" '{"cmd":["echo","hello world"]}'
   $result.Body
   ```
@z

@x
3. Delete the sandbox. If the status code is `202`,
   [poll the operation](/reference/api/sandboxes/latest/operations/getOperation/)
   with `Invoke-Sandbox GET $deleted.Location` until it succeeds.
@y
3. Delete the sandbox. If the status code is `202`,
   [poll the operation](__SUBDIR__/reference/api/sandboxes/latest/operations/getOperation/)
   with `Invoke-Sandbox GET $deleted.Location` until it succeeds.
@z

@x
   ```powershell
   $deleted = Invoke-Sandbox DELETE "/v0/sandboxes/${sandboxId}?force=true"
   $deleted
   ```
@y
   ```powershell
   $deleted = Invoke-Sandbox DELETE "/v0/sandboxes/${sandboxId}?force=true"
   $deleted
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
## Connect to Cloud
@y
## Connect to Cloud
@z

@x
Send the same paths and request bodies to `https://public-api.docker.com`.
From your host, [get a bearer token](../authentication.md#http-api) and include
`Authorization: Bearer $DOCKER_API_TOKEN` in each request.
@y
Send the same paths and request bodies to `https://public-api.docker.com`.
From your host, [get a bearer token](../authentication.md#http-api) and include
`Authorization: Bearer $DOCKER_API_TOKEN` in each request.
@z

@x
From inside a sandbox, you can [use your host's Docker sign-in](../authentication.md#access-the-cloud-api-from-a-sandbox)
and let the sandbox proxy add the header for you.
@y
From inside a sandbox, you can [use your host's Docker sign-in](../authentication.md#access-the-cloud-api-from-a-sandbox)
and let the sandbox proxy add the header for you.
@z

@x
The [HTTP API reference](/reference/api/sandboxes/latest/) lists the supported
operations, request fields, and responses.
@y
The [HTTP API reference](__SUBDIR__/reference/api/sandboxes/latest/) lists the supported
operations, request fields, and responses.
@z
