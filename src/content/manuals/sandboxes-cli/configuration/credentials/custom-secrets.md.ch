%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Configure custom secrets
linkTitle: Custom secrets
description: Configure a secret for requests to specific hosts from a local or cloud sandbox.
keywords: docker sandboxes, credentials, sbx, secrets
@y
title: Configure custom secrets
linkTitle: Custom secrets
description: Configure a secret for requests to specific hosts from a local or cloud sandbox.
keywords: docker sandboxes, credentials, sbx, secrets
@z

@x
Use a custom secret when you need to specify which hosts and headers receive
a token. For a service your kit already declares, [store a service secret](_index.md#store-a-secret).
@y
Use a custom secret when you need to specify which hosts and headers receive
a token. For a service your kit already declares, [store a service secret](_index.md#store-a-secret).
@z

@x
## Set a custom secret
@y
## Set a custom secret
@z

@x
> [!NOTE]
> The `set-custom` command is experimental.
@y
> [!NOTE]
> The `set-custom` command is experimental.
@z

@x
Specify the host that should receive the secret. Use `--env` if your client
reads its credential from an environment variable. For example, to give a
local sandbox access to `api.example.com`, run:
@y
Specify the host that should receive the secret. Use `--env` if your client
reads its credential from an environment variable. For example, to give a
local sandbox access to `api.example.com`, run:
@z

@x
```console
$ sbx secret set-custom --host api.example.com --env API_KEY
```
@y
```console
$ sbx secret set-custom --host api.example.com --env API_KEY
```
@z

@x
Enter the value at the prompt. The CLI returns a placeholder, and the sandbox
receives that placeholder in `API_KEY`. To supply a value from a script, pipe
it to the command with `--value-stdin`:
@y
Enter the value at the prompt. The CLI returns a placeholder, and the sandbox
receives that placeholder in `API_KEY`. To supply a value from a script, pipe
it to the command with `--value-stdin`:
@z

@x
```console
$ printf '%s' "$API_KEY" | sbx secret set-custom --host api.example.com --env API_KEY --value-stdin
```
@y
```console
$ printf '%s' "$API_KEY" | sbx secret set-custom --host api.example.com --env API_KEY --value-stdin
```
@z

@x
Use one value source per command. The CLI rejects `--value-stdin` together
with `--value` or `--token`, or with a local dynamic source. Passing a secret
as a command-line argument can expose it in shell history or the process list.
@y
Use one value source per command. The CLI rejects `--value-stdin` together
with `--value` or `--token`, or with a local dynamic source. Passing a secret
as a command-line argument can expose it in shell history or the process list.
@z

@x
To configure the secret for a cloud sandbox, use the same command with
`--cloud`:
@y
To configure the secret for a cloud sandbox, use the same command with
`--cloud`:
@z

@x
```console
$ sbx --cloud secret set-custom --host api.example.com --env API_KEY
```
@y
```console
$ sbx --cloud secret set-custom --host api.example.com --env API_KEY
```
@z

@x
The cloud CLI derives the secret name from the first host, such as
`api-example-com`. Use `--name` to choose another name. A custom secret name
can't match a built-in service name.
@y
The cloud CLI derives the secret name from the first host, such as
`api-example-com`. Use `--name` to choose another name. A custom secret name
can't match a built-in service name.
@z

@x
To limit a secret to one sandbox, add `--sandbox NAME`. For a cloud sandbox,
set the scoped secret before creating the sandbox. Local custom secret values
must be at least eight characters long, including values from dynamic sources.
Replace shorter values before using them.
@y
To limit a secret to one sandbox, add `--sandbox NAME`. For a cloud sandbox,
set the scoped secret before creating the sandbox. Local custom secret values
must be at least eight characters long, including values from dynamic sources.
Replace shorter values before using them.
@z

@x
## Choose request headers
@y
## Choose request headers
@z

@x
Use `--header` when the service expects a specific header. For example,
add `--header X-Api-Key` to either command above. The proxy uses the header
differently depending on where the sandbox runs:
@y
Use `--header` when the service expects a specific header. For example,
add `--header X-Api-Key` to either command above. The proxy uses the header
differently depending on where the sandbox runs:
@z

@x
| Header behavior | Local sandbox | Cloud sandbox |
| --- | --- | --- |
| What triggers injection | The client sends the placeholder in a configured header on an eligible request to a matching host. The proxy replaces the placeholder in that header. | The destination host matches. The proxy sets the configured header even if the request contains no placeholder. |
| Default when you omit `--header` | A secret without explicit header bindings uses [the default header list](../settings.md#secretcustomdefaultheaders). | The proxy sets `Authorization: Bearer <secret>`. |
| Explicit headers | Repeat `--header` to bind the secret to multiple headers. The proxy substitutes placeholders only in bound request headers. | Specify one header. Its default value is the raw secret. Use `--format` with one `%s` to set the value format, for example `--header Authorization --format 'Bearer %s'`. |
@y
| Header behavior | Local sandbox | Cloud sandbox |
| --- | --- | --- |
| What triggers injection | The client sends the placeholder in a configured header on an eligible request to a matching host. The proxy replaces the placeholder in that header. | The destination host matches. The proxy sets the configured header even if the request contains no placeholder. |
| Default when you omit `--header` | A secret without explicit header bindings uses [the default header list](../settings.md#secretcustomdefaultheaders). | The proxy sets `Authorization: Bearer <secret>`. |
| Explicit headers | Repeat `--header` to bind the secret to multiple headers. The proxy substitutes placeholders only in bound request headers. | Specify one header. Its default value is the raw secret. Use `--format` with one `%s` to set the value format, for example `--header Authorization --format 'Bearer %s'`. |
@z

@x
For local requests eligible for credential injection, the proxy returns
`403 Forbidden` if a placeholder for the target host appears only in headers
the secret isn't bound to. The response names the placeholder and header and
explains how to fix the request. If the proxy substitutes the placeholder in a
bound header, it forwards copies in other headers unchanged.
@y
For local requests eligible for credential injection, the proxy returns
`403 Forbidden` if a placeholder for the target host appears only in headers
the secret isn't bound to. The response names the placeholder and header and
explains how to fix the request. If the proxy substitutes the placeholder in a
bound header, it forwards copies in other headers unchanged.
@z

@x
If `sbx secret ls` warns about a secret without a header binding, use one of
the default headers or bind the header your service reads.
@y
If `sbx secret ls` warns about a secret without a header binding, use one of
the default headers or bind the header your service reads.
@z

@x
To change a secret's header bindings, find its placeholder on the host with
`sbx secret ls`. Run `sbx secret set-custom` with that placeholder and a
`--header` flag for every header the secret should use. For example, add
`X-Custom-Key` to a secret in `my-sandbox` that already uses `Authorization`.
@y
To change a secret's header bindings, find its placeholder on the host with
`sbx secret ls`. Run `sbx secret set-custom` with that placeholder and a
`--header` flag for every header the secret should use. For example, add
`X-Custom-Key` to a secret in `my-sandbox` that already uses `Authorization`.
@z

@x
```console
$ sbx secret set-custom --sandbox my-sandbox --placeholder <PLACEHOLDER> \
    --header Authorization --header X-Custom-Key
```
@y
```console
$ sbx secret set-custom --sandbox my-sandbox --placeholder <PLACEHOLDER> \
    --header Authorization --header X-Custom-Key
```
@z

@x
Use the secret's original scope. Pass `--sandbox` with its sandbox name, or omit
the flag for a global secret. This updates the header list and keeps the
original value or dynamic source, hosts, environment variable, and placeholder.
Setting the secret again without `--header` preserves its existing header
bindings. To change the headers for all secrets that use the defaults, update
the default-header setting.
@y
Use the secret's original scope. Pass `--sandbox` with its sandbox name, or omit
the flag for a global secret. This updates the header list and keeps the
original value or dynamic source, hosts, environment variable, and placeholder.
Setting the secret again without `--header` preserves its existing header
bindings. To change the headers for all secrets that use the defaults, update
the default-header setting.
@z

@x
Header names are case-insensitive. The CLI rejects invalid names and proxy-controlled
headers such as `Host` and `Content-Length`.
@y
Header names are case-insensitive. The CLI rejects invalid names and proxy-controlled
headers such as `Host` and `Content-Length`.
@z

@x
## Target multiple hosts
@y
## Target multiple hosts
@z

@x
Repeat `--host` for each destination. This works in both environments:
@y
Repeat `--host` for each destination. This works in both environments:
@z

@x
```console
$ sbx secret set-custom --host api.example.com --host uploads.example.com --env API_KEY
```
@y
```console
$ sbx secret set-custom --host api.example.com --host uploads.example.com --env API_KEY
```
@z

@x
For cloud sandboxes, use exact DNS names without a scheme, port, or path.
Local sandboxes also support IP addresses and
[hostname patterns](../../../ai-governance/reference/network-rules.md#hostname-patterns).
For example, `*.example.com` matches `api.example.com`, while
`**.example.com` also matches `v2.api.example.com`.
@y
For cloud sandboxes, use exact DNS names without a scheme, port, or path.
Local sandboxes also support IP addresses and
[hostname patterns](../../../ai-governance/reference/network-rules.md#hostname-patterns).
For example, `*.example.com` matches `api.example.com`, while
`**.example.com` also matches `v2.api.example.com`.
@z

@x
## List custom secrets
@y
## List custom secrets
@z

@x
Run `sbx secret ls` for the local store or `sbx --cloud secret ls` for the
cloud store. Both listings include custom secrets. In the cloud table, look
for `custom` in the **TYPE** column. Use `--sandbox NAME` with either command
to list secrets scoped to that sandbox.
@y
Run `sbx secret ls` for the local store or `sbx --cloud secret ls` for the
cloud store. Both listings include custom secrets. In the cloud table, look
for `custom` in the **TYPE** column. Use `--sandbox NAME` with either command
to list secrets scoped to that sandbox.
@z

@x
To find the cloud secret from the example by name:
@y
To find the cloud secret from the example by name:
@z

@x
```console
$ sbx --cloud secret ls --service api-example-com
```
@y
```console
$ sbx --cloud secret ls --service api-example-com
```
@z

@x
For a local secret, you can also filter by host, environment variable, or
placeholder. These filters apply to the local listing only:
@y
For a local secret, you can also filter by host, environment variable, or
placeholder. These filters apply to the local listing only:
@z

@x
```console
$ sbx secret ls --host api.example.com
$ sbx secret ls --env-name API_KEY
$ sbx secret ls --placeholder <PLACEHOLDER>
```
@y
```console
$ sbx secret ls --host api.example.com
$ sbx secret ls --env-name API_KEY
$ sbx secret ls --placeholder <PLACEHOLDER>
```
@z

@x
The local listing shows explicit header bindings or `(default)` for secrets
that use the default header setting.
@y
The local listing shows explicit header bindings or `(default)` for secrets
that use the default header setting.
@z

@x
## Remove a custom secret
@y
## Remove a custom secret
@z

@x
Use the placeholder from the local listing or the name from the cloud listing:
@y
Use the placeholder from the local listing or the name from the cloud listing:
@z

@x
```console
$ sbx secret rm --placeholder <PLACEHOLDER>
$ sbx --cloud secret rm api-example-com
```
@y
```console
$ sbx secret rm --placeholder <PLACEHOLDER>
$ sbx --cloud secret rm api-example-com
```
@z

@x
You can also remove a cloud secret by host with
`sbx --cloud secret rm --host api.example.com`. If several secrets in the
scope match that host, remove the secret by name.
@y
You can also remove a cloud secret by host with
`sbx --cloud secret rm --host api.example.com`. If several secrets in the
scope match that host, remove the secret by name.
@z

@x
## Retrieve a secret from a host tool
@y
## Retrieve a secret from a host tool
@z

@x
For local sandboxes, use [dynamic secret sources](secret-sources.md#use-a-dynamic-secret-source).
Pass `--ref` for a vault reference or `--command` for a host command:
@y
For local sandboxes, use [dynamic secret sources](secret-sources.md#use-a-dynamic-secret-source).
Pass `--ref` for a vault reference or `--command` for a host command:
@z

@x
```console
$ sbx secret set-custom \
    --host api.example.com \
    --env API_KEY \
    --ref 'op://Work/Example/credential'
```
@y
```console
$ sbx secret set-custom \
    --host api.example.com \
    --env API_KEY \
    --ref 'op://Work/Example/credential'
```
@z

@x
Dynamic custom secrets resolve on demand by default. Pass `--refresh` with a
duration to cache the resolved value. The verification and error-output flags
work the same as they do for service secrets. `--ref` and `--command` can't be
combined with `--value` or `--token`.
@y
Dynamic custom secrets resolve on demand by default. Pass `--refresh` with a
duration to cache the resolved value. The verification and error-output flags
work the same as they do for service secrets. `--ref` and `--command` can't be
combined with `--value` or `--token`.
@z

@x
## Install npm packages from GitHub Packages
@y
## Install npm packages from GitHub Packages
@z

@x
The built-in `github` service doesn't inject credentials into requests to
`npm.pkg.github.com`. To install private npm packages from GitHub Packages,
add a custom secret for that host.
@y
The built-in `github` service doesn't inject credentials into requests to
`npm.pkg.github.com`. To install private npm packages from GitHub Packages,
add a custom secret for that host.
@z

@x
On the host, authenticate the GitHub CLI with a token that can read the package.
GitHub documents a personal access token (classic) with at least `read:packages`
scope for this use. See
[Authenticating to GitHub Packages](https://docs.github.com/en/packages/working-with-a-github-packages-registry/working-with-the-npm-registry#authenticating-to-github-packages).
Then register the token source, replacing `my-sandbox` with your sandbox's name:
@y
On the host, authenticate the GitHub CLI with a token that can read the package.
GitHub documents a personal access token (classic) with at least `read:packages`
scope for this use. See
[Authenticating to GitHub Packages](https://docs.github.com/en/packages/working-with-a-github-packages-registry/working-with-the-npm-registry#authenticating-to-github-packages).
Then register the token source, replacing `my-sandbox` with your sandbox's name:
@z

@x
```console
$ sbx secret set-custom \
    --sandbox my-sandbox \
    --host npm.pkg.github.com \
    --env NODE_AUTH_TOKEN \
    --command 'gh auth token'
```
@y
```console
$ sbx secret set-custom \
    --sandbox my-sandbox \
    --host npm.pkg.github.com \
    --env NODE_AUTH_TOKEN \
    --command 'gh auth token'
```
@z

@x
The command prints a generated placeholder. For an existing sandbox, set
`NODE_AUTH_TOKEN` to that placeholder using `sbx run -e` for an agent session,
or `/etc/sandbox-persistent.sh` for future sessions. See
[Set environment variables](../../usage.md#set-environment-variables).
Use the placeholder, not the actual GitHub token.
@y
The command prints a generated placeholder. For an existing sandbox, set
`NODE_AUTH_TOKEN` to that placeholder using `sbx run -e` for an agent session,
or `/etc/sandbox-persistent.sh` for future sessions. See
[Set environment variables](../../usage.md#set-environment-variables).
Use the placeholder, not the actual GitHub token.
@z

@x
Inside the sandbox, add the following entries to your project's `.npmrc`,
replacing `@my-org` with the package's scope. Keep `${NODE_AUTH_TOKEN}` literal
so npm reads the environment variable:
@y
Inside the sandbox, add the following entries to your project's `.npmrc`,
replacing `@my-org` with the package's scope. Keep `${NODE_AUTH_TOKEN}` literal
so npm reads the environment variable:
@z

@x
```ini
@my-org:registry=https://npm.pkg.github.com
//npm.pkg.github.com/:_authToken=${NODE_AUTH_TOKEN}
```
@y
```ini
@my-org:registry=https://npm.pkg.github.com
//npm.pkg.github.com/:_authToken=${NODE_AUTH_TOKEN}
```
@z

@x
Install the package inside the sandbox:
@y
Install the package inside the sandbox:
@z

@x
```console
$ npm install @my-org/my-package
```
@y
```console
$ npm install @my-org/my-package
```
@z

@x
Replace `@my-org/my-package` with your package name. npm sends the placeholder
to `npm.pkg.github.com`, and the proxy replaces it with the token retrieved by
`gh auth token` on the host.
@y
Replace `@my-org/my-package` with your package name. npm sends the placeholder
to `npm.pkg.github.com`, and the proxy replaces it with the token retrieved by
`gh auth token` on the host.
@z

@x
## How the local proxy handles secrets in responses
@y
## How the local proxy handles secrets in responses
@z

@x
A service might include a secret in its response, for example in an error
message that repeats the request headers. When the local proxy inserts a custom
secret into a request, it checks the response headers and body and masks
matching secret values before returning the response to the sandbox. It
recognizes the original value and JSON-escaped, percent-encoded, and base64
forms.
@y
A service might include a secret in its response, for example in an error
message that repeats the request headers. When the local proxy inserts a custom
secret into a request, it checks the response headers and body and masks
matching secret values before returning the response to the sandbox. It
recognizes the original value and JSON-escaped, percent-encoded, and base64
forms.
@z

@x
This filtering cannot guarantee that a secret stays hidden. It doesn't inspect
WebSocket messages or recognize every way a service could transform a secret,
such as splitting it across separate fields. Filtering applies only when the
proxy inserted a custom secret into the request.
@y
This filtering cannot guarantee that a secret stays hidden. It doesn't inspect
WebSocket messages or recognize every way a service could transform a secret,
such as splitting it across separate fields. Filtering applies only when the
proxy inserted a custom secret into the request.
@z

@x
Masking a secret can change the response format and make it unreadable by the
client.
@y
Masking a secret can change the response format and make it unreadable by the
client.
@z

@x
For these requests, the proxy returns `502 Bad Gateway` instead of forwarding
partial responses (`206`) or responses with unsupported content encodings.
@y
For these requests, the proxy returns `502 Bad Gateway` instead of forwarding
partial responses (`206`) or responses with unsupported content encodings.
@z

@x
If credential approval blocks authentication on a kit-declared route, the proxy
removes authentication headers such as `Authorization` and `x-api-key`. This
also removes custom secrets placed in those headers. Custom secrets in other
headers aren't affected. See [Credential bindings](kit-approval.md).
@y
If credential approval blocks authentication on a kit-declared route, the proxy
removes authentication headers such as `Authorization` and `x-api-key`. This
also removes custom secrets placed in those headers. Custom secrets in other
headers aren't affected. See [Credential bindings](kit-approval.md).
@z
