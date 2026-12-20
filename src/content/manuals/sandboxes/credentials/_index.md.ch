%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Credentials and secrets
description: Choose credentials for the services your sandbox uses.
keywords: docker sandboxes, credentials, secrets, proxy
@y
title: Credentials and secrets
description: Choose credentials for the services your sandbox uses.
keywords: docker sandboxes, credentials, secrets, proxy
@z

@x
When your agent needs an API key or token to call a service, you can save
the credential as a secret. For example, an agent that uses
[Docker AI Models](../models.md) can run without a separate model provider
key, but it still needs a GitHub credential to open a pull request.
@y
When your agent needs an API key or token to call a service, you can save
the credential as a secret. For example, an agent that uses
[Docker AI Models](../models.md) can run without a separate model provider
key, but it still needs a GitHub credential to open a pull request.
@z

@x
For a managed API key, a proxy outside the sandbox adds the key to
requests to the service. The agent can use the service without reading
the key. [Where you save the secret](storage.md) determines which
sandboxes can use it.
@y
For a managed API key, a proxy outside the sandbox adds the key to
requests to the service. The agent can use the service without reading
the key. [Where you save the secret](storage.md) determines which
sandboxes can use it.
@z

@x
## Choose a secret for an API
@y
## Choose a secret for an API
@z

@x
If one of your [kits](../kits/_index.md) declares the service, save a
service secret. For example, to use Claude Code with an Anthropic API key,
save the key for the Anthropic service. The kit specifies which requests
use that key. You can save the secret with the
[CLI](/manuals/sandboxes-cli/configuration/credentials/_index.md#store-a-secret)
or in the [web console](/manuals/sandboxes-web/secrets.md#configure-a-secret).
Some agents also support signing in to a provider with OAuth.
@y
If one of your [kits](../kits/_index.md) declares the service, save a
service secret. For example, to use Claude Code with an Anthropic API key,
save the key for the Anthropic service. The kit specifies which requests
use that key. You can save the secret with the
[CLI](/manuals/sandboxes-cli/configuration/credentials/_index.md#store-a-secret)
or in the [web console](/manuals/sandboxes-web/secrets.md#configure-a-secret).
Some agents also support signing in to a provider with OAuth.
@z

@x
## Custom secrets
@y
## Custom secrets
@z

@x
A custom secret gives a sandbox access to an API whose authentication
settings you supply. For example, an agent might need to look up an issue in
your company's internal tracker. If the kit has no service declaration for
that tracker, create a custom secret with the tracker's API token, hostname,
and request header, such as `X-Api-Key`. You can use the existing kit.
@y
A custom secret gives a sandbox access to an API whose authentication
settings you supply. For example, an agent might need to look up an issue in
your company's internal tracker. If the kit has no service declaration for
that tracker, create a custom secret with the tracker's API token, hostname,
and request header, such as `X-Api-Key`. You can use the existing kit.
@z

@x
The token stays in the secret store. The sandbox proxy supplies it on requests
that match the configured destination. If the client expects a token in its
configuration, use the generated placeholder there. See
[How credential injection works](injection.md) for how the proxy matches a
request in each environment.
@y
The token stays in the secret store. The sandbox proxy supplies it on requests
that match the configured destination. If the client expects a token in its
configuration, use the generated placeholder there. See
[How credential injection works](injection.md) for how the proxy matches a
request in each environment.
@z

@x
[Configure a custom secret with the CLI](/manuals/sandboxes-cli/configuration/credentials/custom-secrets.md)
or [add one in the web console](/manuals/sandboxes-web/secrets.md#add-a-custom-secret).
@y
[Configure a custom secret with the CLI](/manuals/sandboxes-cli/configuration/credentials/custom-secrets.md)
or [add one in the web console](/manuals/sandboxes-web/secrets.md#add-a-custom-secret).
@z

@x
## Credentials for images and tools
@y
## Credentials for images and tools
@z

@x
To pull a private image or kit locally, configure
[registry credentials](/manuals/sandboxes-cli/configuration/credentials/registry-access.md).
@y
To pull a private image or kit locally, configure
[registry credentials](/manuals/sandboxes-cli/configuration/credentials/registry-access.md).
@z

@x
The local MCP gateway uses its own secrets to connect to MCP servers on
behalf of agents. See how [MCP tools](../mcp-tools.md) connect to a sandbox and how to configure
[MCP secrets](/manuals/sandboxes-cli/mcp-gateway.md#manage-header-secrets).
@y
The local MCP gateway uses its own secrets to connect to MCP servers on
behalf of agents. See how [MCP tools](../mcp-tools.md) connect to a sandbox and how to configure
[MCP secrets](/manuals/sandboxes-cli/mcp-gateway.md#manage-header-secrets).
@z
