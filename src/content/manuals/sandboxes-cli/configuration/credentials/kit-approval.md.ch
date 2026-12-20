%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Approve kit credentials for a local sandbox
linkTitle: Kit approval
description: Approve credential use and configure bindings for unattended local sandbox runs.
keywords: docker sandboxes, credentials, sbx, secrets
@y
title: Approve kit credentials for a local sandbox
linkTitle: Kit approval
description: Approve credential use and configure bindings for unattended local sandbox runs.
keywords: docker sandboxes, credentials, sbx, secrets
@z

@x
When you launch a kit in a local sandbox, `sbx` asks which credentials the
kit can use and which domains can receive them. Kits shipped with `sbx`
don't require this approval step.
@y
When you launch a kit in a local sandbox, `sbx` asks which credentials the
kit can use and which domains can receive them. Kits shipped with `sbx`
don't require this approval step.
@z

@x
## First-run approval
@y
## First-run approval
@z

@x
When a kit needs a credential that has no binding, `sbx` walks you through
approving one. For an API key, you can use a value already in the secret
store or enter one at the prompt. For OAuth, you approve the sign-in flow. In
both cases, you approve the domains declared by the kit. `sbx` writes the entry
to `credentials.yaml`.
@y
When a kit needs a credential that has no binding, `sbx` walks you through
approving one. For an API key, you can use a value already in the secret
store or enter one at the prompt. For OAuth, you approve the sign-in flow. In
both cases, you approve the domains declared by the kit. `sbx` writes the entry
to `credentials.yaml`.
@z

@x
In non-interactive contexts (CI or `--detach`), there's no one to answer the
prompt. In `sbx`, the sandbox starts with the credential withheld when no
binding exists or the binding lists no domains for either mechanism. For a
required credential, `sbx` prints a warning rather than failing sandbox creation.
This is a limitation of `sbx` enforcement: kit authors
shouldn't rely on a required credential being available merely because the
sandbox started.
@y
In non-interactive contexts (CI or `--detach`), there's no one to answer the
prompt. In `sbx`, the sandbox starts with the credential withheld when no
binding exists or the binding lists no domains for either mechanism. For a
required credential, `sbx` prints a warning rather than failing sandbox creation.
This is a limitation of `sbx` enforcement: kit authors
shouldn't rely on a required credential being available merely because the
sandbox started.
@z

@x
Pre-create the binding by running the kit interactively once or by writing
`credentials.yaml` directly before running unattended.
@y
Pre-create the binding by running the kit interactively once or by writing
`credentials.yaml` directly before running unattended.
@z

@x
The kit's credential injection rules and network permissions still constrain
which requests can carry the credential.
@y
The kit's credential injection rules and network permissions still constrain
which requests can carry the credential.
@z

@x
## Kits that require a binding
@y
## Kits that require a binding
@z

@x
Approval is required regardless of schema version. If a kit extends a
built-in agent, you must approve its use of the inherited credentials. You must
also approve a kit that requests the same service itself.
@y
Approval is required regardless of schema version. If a kit extends a
built-in agent, you must approve its use of the inherited credentials. You must
also approve a kit that requests the same service itself.
@z

@x
## Edit a binding
@y
## Edit a binding
@z

@x
On the machine running the CLI, `sbx` saves approvals in
`~/.config/sbx/credentials.yaml` or, on Windows, `%APPDATA%\sbx\credentials.yaml`.
You can also edit this file directly.
@y
On the machine running the CLI, `sbx` saves approvals in
`~/.config/sbx/credentials.yaml` or, on Windows, `%APPDATA%\sbx\credentials.yaml`.
You can also edit this file directly.
@z

@x
Each entry under `bindings` is keyed by a
[service identifier](_index.md#built-in-services). Each service lists its approved
domains separately for API keys and OAuth:
@y
Each entry under `bindings` is keyed by a
[service identifier](_index.md#built-in-services). Each service lists its approved
domains separately for API keys and OAuth:
@z

@x
- `apiKey.domains` controls where the proxy can send the stored API key.
- `oauth.domains` controls where the proxy can send OAuth tokens, including API
  keys obtained through OAuth.
@y
- `apiKey.domains` controls where the proxy can send the stored API key.
- `oauth.domains` controls where the proxy can send OAuth tokens, including API
  keys obtained through OAuth.
@z

@x
Approval under one list doesn't grant approval under the other. If a kit
requests additional domains, `sbx` asks you to approve them.
@y
Approval under one list doesn't grant approval under the other. If a kit
requests additional domains, `sbx` asks you to approve them.
@z

@x
```yaml
bindings:
  anthropic:
    apiKey:
      domains: [api.anthropic.com]
  github:
    apiKey:
      domains: [api.github.com, github.com]
```
@y
```yaml
bindings:
  anthropic:
    apiKey:
      domains: [api.anthropic.com]
  github:
    apiKey:
      domains: [api.github.com, github.com]
```
@z

@x
The file stores your approvals, not your secrets. An entry with both domain
lists empty grants no access and is treated as missing. Declining a credential
writes no entry at all.
@y
The file stores your approvals, not your secrets. An entry with both domain
lists empty grants no access and is treated as missing. Declining a credential
writes no entry at all.
@z

@x
When provisioning a cloud sandbox from an environment file, `sbx` merges
the file's declared bindings into the same client-side approvals file.
See [Environment file bindings](../environment-files.md#bindings).
@y
When provisioning a cloud sandbox from an environment file, `sbx` merges
the file's declared bindings into the same client-side approvals file.
See [Environment file bindings](../environment-files.md#bindings).
@z
