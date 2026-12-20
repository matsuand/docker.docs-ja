%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Manage credentials
linkTitle: Credentials
@y
title: Manage credentials
linkTitle: Credentials
@z

@x
description: Set, scope, and remove credentials for local and cloud sandboxes with the sbx CLI.
keywords: docker sandboxes, credentials, api keys, authentication, proxy, ssh agent, secrets
@y
description: Set, scope, and remove credentials for local and cloud sandboxes with the sbx CLI.
keywords: docker sandboxes, credentials, api keys, authentication, proxy, ssh agent, secrets
@z

@x
When an agent needs an API key or token, save it as a secret for the service
it calls. You can use [Docker inference credits](/manuals/sandboxes/models.md)
without setting a provider key.
You can still give the agent access to tools such as GitHub.
@y
When an agent needs an API key or token, save it as a secret for the service
it calls. You can use [Docker inference credits](/manuals/sandboxes/models.md)
without setting a provider key.
You can still give the agent access to tools such as GitHub.
@z

@x
## Store a secret
@y
## Store a secret
@z

@x
To give Claude Code access to Anthropic, enter your API key at the
`sbx secret set` prompt, then launch the sandbox.
@y
To give Claude Code access to Anthropic, enter your API key at the
`sbx secret set` prompt, then launch the sandbox.
@z

@x
```console
$ sbx secret set anthropic
$ sbx run claude --name my-project
```
@y
```console
$ sbx secret set anthropic
$ sbx run claude --name my-project
```
@z

@x
For another provider, use its [service identifier](#built-in-services).
If you use a provider subscription, check the sign-in instructions for
[your agent](../../agents/).
@y
For another provider, use its [service identifier](#built-in-services).
If you use a provider subscription, check the sign-in instructions for
[your agent](../../agents/).
@z

@x
To launch in the cloud, add `--cloud` to both commands. The CLI uses separate
secret stores for local and cloud sandboxes, so enter the key in the cloud
store even if you've already configured it locally.
@y
To launch in the cloud, add `--cloud` to both commands. The CLI uses separate
secret stores for local and cloud sandboxes, so enter the key in the cloud
store even if you've already configured it locally.
@z

@x
```console
$ sbx --cloud secret set anthropic
$ sbx --cloud run claude --name cloud-project
```
@y
```console
$ sbx --cloud secret set anthropic
$ sbx --cloud run claude --name cloud-project
```
@z

@x
For Codex with OpenAI OAuth, use `sbx --cloud secret set openai --oauth`.
@y
For Codex with OpenAI OAuth, use `sbx --cloud secret set openai --oauth`.
@z

@x
## Limit a secret to one sandbox
@y
## Limit a secret to one sandbox
@z

@x
A service secret is available to sandboxes that use the same secret store.
To give one sandbox its own key for that service, specify its name:
@y
A service secret is available to sandboxes that use the same secret store.
To give one sandbox its own key for that service, specify its name:
@z

@x
```console
$ sbx secret set openai --sandbox my-sandbox
```
@y
```console
$ sbx secret set openai --sandbox my-sandbox
```
@z

@x
The sandbox-specific value takes precedence. Local service secrets take
effect in running sandboxes. For a cloud sandbox, set its secret before
creating it, using `sbx --cloud secret set openai --sandbox my-sandbox`.
Cloud OAuth credentials always use account scope.
@y
The sandbox-specific value takes precedence. Local service secrets take
effect in running sandboxes. For a cloud sandbox, set its secret before
creating it, using `sbx --cloud secret set openai --sandbox my-sandbox`.
Cloud OAuth credentials always use account scope.
@z

@x
## List and remove secrets
@y
## List and remove secrets
@z

@x
Run `sbx secret ls` to find the service name and scope. Use both when
removing a sandbox-specific secret. For a shared secret, omit `--sandbox`.
@y
Run `sbx secret ls` to find the service name and scope. Use both when
removing a sandbox-specific secret. For a shared secret, omit `--sandbox`.
@z

@x
| Task | Local sandbox | Cloud sandbox |
| --- | --- | --- |
| List secrets | `sbx secret ls` | `sbx --cloud secret ls` |
| Remove a shared secret | `sbx secret rm github` | `sbx --cloud secret rm github` |
| Remove a sandbox-specific secret | `sbx secret rm github --sandbox my-sandbox` | `sbx --cloud secret rm github --sandbox my-sandbox` |
@y
| Task | Local sandbox | Cloud sandbox |
| --- | --- | --- |
| List secrets | `sbx secret ls` | `sbx --cloud secret ls` |
| Remove a shared secret | `sbx secret rm github` | `sbx --cloud secret rm github` |
| Remove a sandbox-specific secret | `sbx secret rm github --sandbox my-sandbox` | `sbx --cloud secret rm github --sandbox my-sandbox` |
@z

@x
If you remove a local sandbox-specific secret, the sandbox can use the global
value for that service again, if one exists. Cloud removal asks for
confirmation. Use `--force` in scripts and remove each cloud secret individually.
@y
If you remove a local sandbox-specific secret, the sandbox can use the global
value for that service again, if one exists. Cloud removal asks for
confirmation. Use `--force` in scripts and remove each cloud secret individually.
@z

@x
If you see names starting with `mcp:` in the local listing, those belong
to the [MCP gateway](../../mcp-gateway.md). The gateway uses them for OAuth
client secrets and custom request headers.
@y
If you see names starting with `mcp:` in the local listing, those belong
to the [MCP gateway](../../mcp-gateway.md). The gateway uses them for OAuth
client secrets and custom request headers.
@z

@x
## Built-in services
@y
## Built-in services
@z

@x
Choose the service identifier for the credential you want to set.
@y
Choose the service identifier for the credential you want to set.
@z

@x
| Service | Local API domains | Cloud authentication |
| --- | --- | --- |
| `anthropic` | `api.anthropic.com`, `console.anthropic.com`, `claude.ai`, `mcp-proxy.anthropic.com` | API key |
| `cursor` | `api2.cursor.sh`, `api3.cursor.sh`, `repo42.cursor.sh`, `cursor.com` | API key |
| `droid` | `api.factory.ai`, `app.factory.ai`, `relay.factory.ai` | API key; cloud-managed OAuth is not supported |
| `github` | `api.github.com`, `github.com`, `raw.githubusercontent.com`, `gist.github.com`, `copilot.github.com`, `api.githubcopilot.com` | Token |
| `google` | `generativelanguage.googleapis.com`, `oauth2.googleapis.com`, `aiplatform.googleapis.com`, `vertexai.googleapis.com` | API key |
| `groq` | `api.groq.com` | API key |
| `mistral` | `api.mistral.ai` | API key |
| `nebius` | `api.studio.nebius.com`, `api.tokenfactory.nebius.com` | API key |
| `openai` | `api.openai.com`, `openai.com`, `chatgpt.com`, `www.chatgpt.com` | API key or OAuth |
| `openrouter` | `openrouter.ai` | Use a [custom secret](custom-secrets.md#set-a-custom-secret) |
| `xai` | `api.x.ai` | API key |
@y
| Service | Local API domains | Cloud authentication |
| --- | --- | --- |
| `anthropic` | `api.anthropic.com`, `console.anthropic.com`, `claude.ai`, `mcp-proxy.anthropic.com` | API key |
| `cursor` | `api2.cursor.sh`, `api3.cursor.sh`, `repo42.cursor.sh`, `cursor.com` | API key |
| `droid` | `api.factory.ai`, `app.factory.ai`, `relay.factory.ai` | API key; cloud-managed OAuth is not supported |
| `github` | `api.github.com`, `github.com`, `raw.githubusercontent.com`, `gist.github.com`, `copilot.github.com`, `api.githubcopilot.com` | Token |
| `google` | `generativelanguage.googleapis.com`, `oauth2.googleapis.com`, `aiplatform.googleapis.com`, `vertexai.googleapis.com` | API key |
| `groq` | `api.groq.com` | API key |
| `mistral` | `api.mistral.ai` | API key |
| `nebius` | `api.studio.nebius.com`, `api.tokenfactory.nebius.com` | API key |
| `openai` | `api.openai.com`, `openai.com`, `chatgpt.com`, `www.chatgpt.com` | API key or OAuth |
| `openrouter` | `openrouter.ai` | Use a [custom secret](custom-secrets.md#set-a-custom-secret) |
| `xai` | `api.x.ai` | API key |
@z

@x
### Services declared by kits
@y
### Services declared by kits
@z

@x
If your local kit declares a service, use its identifier with
`sbx secret set`. For example, run `sbx secret set my-service` and approve
the kit's credential request when prompted. See [Approve kit access](kit-approval.md)
to prepare a binding for an unattended run.
@y
If your local kit declares a service, use its identifier with
`sbx secret set`. For example, run `sbx secret set my-service` and approve
the kit's credential request when prompted. See [Approve kit access](kit-approval.md)
to prepare a binding for an unattended run.
@z

@x
## Other credential tasks
@y
## Other credential tasks
@z

@x
- [Configure a custom secret](custom-secrets.md) for a service that needs a specific host and header.
- [Import or resolve a host credential](secret-sources.md) from your shell, a local command, or a vault.
- [Configure registry access](registry-access.md) to pull private images or publish images from a local sandbox.
- [Approve a kit’s credential requests](kit-approval.md) before running it unattended.
- [Declare a service in a kit](/manuals/sandboxes/kits/author/capabilities.md#declare-credentials-for-a-service) when authoring a workload.
- [Forward an SSH agent](/manuals/sandboxes-cli/workflows/git.md#configure-ssh-agent-forwarding) for Git operations and commit signing.
- [Check credential storage and scope](/manuals/sandboxes/credentials/storage.md) before moving a sandbox.
- [Find the local secret store](local-secret-store.md) to check where the CLI saves secrets on your operating system.
@y
- [Configure a custom secret](custom-secrets.md) for a service that needs a specific host and header.
- [Import or resolve a host credential](secret-sources.md) from your shell, a local command, or a vault.
- [Configure registry access](registry-access.md) to pull private images or publish images from a local sandbox.
- [Approve a kit’s credential requests](kit-approval.md) before running it unattended.
- [Declare a service in a kit](/manuals/sandboxes/kits/author/capabilities.md#declare-credentials-for-a-service) when authoring a workload.
- [Forward an SSH agent](/manuals/sandboxes-cli/workflows/git.md#configure-ssh-agent-forwarding) for Git operations and commit signing.
- [Check credential storage and scope](/manuals/sandboxes/credentials/storage.md) before moving a sandbox.
- [Find the local secret store](local-secret-store.md) to check where the CLI saves secrets on your operating system.
@z
