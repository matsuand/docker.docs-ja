%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Use MCP tools in the web console
linkTitle: MCP tools
description: Connect a remote MCP server, authorize your account, and select its tools for a cloud sandbox.
keywords: docker sandboxes, mcp servers, mcp tools, authorization, remote url
@y
title: Use MCP tools in the web console
linkTitle: MCP tools
description: Connect a remote MCP server, authorize your account, and select its tools for a cloud sandbox.
keywords: docker sandboxes, mcp servers, mcp tools, authorization, remote url
@z

@x
Open **MCP** to connect a server that provides [tools for your agent](/manuals/sandboxes/mcp-tools.md).
You can select connected servers when launching cloud sandboxes from the console.
@y
Open **MCP** to connect a server that provides [tools for your agent](/manuals/sandboxes/mcp-tools.md).
You can select connected servers when launching cloud sandboxes from the console.
@z

@x
## Connect a predefined server
@y
## Connect a predefined server
@z

@x
1. Open **MCP** and choose a predefined server.
2. Connect the server.
3. Authorize access if prompted.
@y
1. Open **MCP** and choose a predefined server.
2. Connect the server.
3. Authorize access if prompted.
@z

@x
## Add a server by URL
@y
## Add a server by URL
@z

@x
To connect a server that is not predefined:
@y
To connect a server that is not predefined:
@z

@x
1. Open **MCP** and find **Add a server**.
2. Enter a streamable HTTP MCP endpoint in **Remote MCP URL**.
3. Select **Add**. Public servers are ready immediately. For servers that
   require an account, authorize access after adding the server.
@y
1. Open **MCP** and find **Add a server**.
2. Enter a streamable HTTP MCP endpoint in **Remote MCP URL**.
3. Select **Add**. Public servers are ready immediately. For servers that
   require an account, authorize access after adding the server.
@z

@x
## Select tools for a sandbox
@y
## Select tools for a sandbox
@z

@x
Select servers at launch. If you leave the selection empty, the cloud
sandbox starts without an MCP gateway.
@y
Select servers at launch. If you leave the selection empty, the cloud
sandbox starts without an MCP gateway.
@z

@x
1. Open the tools control in the sandbox launcher.
2. Select the server whose tools the agent needs. To connect a custom server
   directly from the launcher, enter its remote MCP URL and select **Connect**.
3. If prompted, sign in to the service and authorize access.
4. Launch the sandbox. In the agent's terminal, ask it to use one of the
   selected server's tools.
@y
1. Open the tools control in the sandbox launcher.
2. Select the server whose tools the agent needs. To connect a custom server
   directly from the launcher, enter its remote MCP URL and select **Connect**.
3. If prompted, sign in to the service and authorize access.
4. Launch the sandbox. In the agent's terminal, ask it to use one of the
   selected server's tools.
@z

@x
To use a different selection, launch another sandbox with the servers you need.
@y
To use a different selection, launch another sandbox with the servers you need.
@z

@x
To control which hosts a cloud sandbox can contact directly, use
[network policies](policies.md). The console has no MCP-specific policy controls.
@y
To control which hosts a cloud sandbox can contact directly, use
[network policies](policies.md). The console has no MCP-specific policy controls.
@z

@x
## Use tools from another client
@y
## Use tools from another client
@z

@x
After you connect a server, the **MCP** page shows your personal gateway
under **MCP Gateway endpoint URL**. Use this URL to access your connected
servers from an external MCP client. Select **Add to your client**, choose your
client, and follow the connection and authorization instructions. Supported
options are Docker Sandboxes (SBX), Claude Code, Codex CLI, Cursor, VS Code,
and MCP Inspector. The first connection opens browser sign-in. There is no
token to copy.
@y
After you connect a server, the **MCP** page shows your personal gateway
under **MCP Gateway endpoint URL**. Use this URL to access your connected
servers from an external MCP client. Select **Add to your client**, choose your
client, and follow the connection and authorization instructions. Supported
options are Docker Sandboxes (SBX), Claude Code, Codex CLI, Cursor, VS Code,
and MCP Inspector. The first connection opens browser sign-in. There is no
token to copy.
@z

@x
Sign-in is confirmed only for the listed clients. Follow the instructions for
your client, including any exact flag or setting shown. Other clients may
fail sign-in with an error page that looks like a password problem.
@y
Sign-in is confirmed only for the listed clients. Follow the instructions for
your client, including any exact flag or setting shown. Other clients may
fail sign-in with an error page that looks like a password problem.
@z
