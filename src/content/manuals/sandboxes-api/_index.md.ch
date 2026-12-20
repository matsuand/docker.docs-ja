%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

% __SUBDIR__ 対応

@x
title: Docker Sandboxes SDK
linkTitle: Sandboxes API and SDK
description: Create local and cloud sandboxes and run commands from your application with the Go SDK or REST API.
keywords: Docker Sandboxes, Cloud, REST API, Go SDK
@y
title: Docker Sandboxes SDK
linkTitle: Sandboxes API and SDK
description: Create local and cloud sandboxes and run commands from your application with the Go SDK or REST API.
keywords: Docker Sandboxes, Cloud, REST API, Go SDK
@z

% grid:

@x
  - title: Get started with Go
    description: Install the Go SDK and run your first command in a local sandbox.
    link: /sandboxes-api/go-sdk/get-started/
    icon: code
@y
  - title: Get started with Go
    description: Install the Go SDK and run your first command in a local sandbox.
    link: __SUBDIR__/sandboxes-api/go-sdk/get-started/
    icon: code
@z

@x
  - title: Get started with the REST API
    description: Create a sandbox, run a command, and clean up with the REST API.
    link: /sandboxes-api/http-api/get-started/
    icon: terminal
@y
  - title: Get started with the REST API
    description: Create a sandbox, run a command, and clean up with the REST API.
    link: __SUBDIR__/sandboxes-api/http-api/get-started/
    icon: terminal
@z

@x
Use the Go SDK or REST API to create and manage isolated sandboxes from your
application. Run agents, tools, and jobs on your machine or in Docker Cloud
Sandboxes.
@y
Use the Go SDK or REST API to create and manage isolated sandboxes from your
application. Run agents, tools, and jobs on your machine or in Docker Cloud
Sandboxes.
@z

@x
```go
package main
@y
```go
package main
@z

@x
import (
    "context"
    "fmt"
@y
import (
    "context"
    "fmt"
@z

@x
    sandbox "github.com/docker/sandbox-sdk/go"
)
@y
    sandbox "github.com/docker/sandbox-sdk/go"
)
@z

@x
func main() {
    ctx := context.Background()
@y
func main() {
    ctx := context.Background()
@z

@x
    box, _ := sandbox.CreateSandbox(ctx)
    defer box.Delete(ctx)
@y
    box, _ := sandbox.CreateSandbox(ctx)
    defer box.Delete(ctx)
@z

@x
    out, _ := box.Command("echo", "hello world").CombinedOutput(ctx)
    fmt.Println(string(out))
}
```
@y
    out, _ := box.Command("echo", "hello world").CombinedOutput(ctx)
    fmt.Println(string(out))
}
```
@z

@x
This Go program starts a local sandbox, runs `echo`, and prints what the command
returns. It deletes the sandbox on exit.
@y
This Go program starts a local sandbox, runs `echo`, and prints what the command
returns. It deletes the sandbox on exit.
@z

@x
{{< grid cols=2 level=2 >}}
@y
{{< grid cols=2 level=2 >}}
@z

@x
Python and TypeScript SDKs are coming soon.
@y
Python and TypeScript SDKs are coming soon.
@z

@x
Report issues in the [Docker Sandboxes SDK issue tracker](https://github.com/docker/sandbox-sdk/issues).
@y
Report issues in the [Docker Sandboxes SDK issue tracker](https://github.com/docker/sandbox-sdk/issues).
@z

@x
> [!NOTE]
>
> This API is experimental. Features, interfaces, and behavior may change.
@y
> [!NOTE]
>
> This API is experimental. Features, interfaces, and behavior may change.
@z
