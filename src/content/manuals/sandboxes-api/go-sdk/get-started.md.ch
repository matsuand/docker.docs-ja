%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Get started with the Sandboxes Go SDK
linkTitle: Get started
description: Run your first command in a local sandbox using the Go SDK.
keywords: Docker Sandboxes, Go SDK, local sandbox, quickstart
@y
title: Get started with the Sandboxes Go SDK
linkTitle: Get started
description: Run your first command in a local sandbox using the Go SDK.
keywords: Docker Sandboxes, Go SDK, local sandbox, quickstart
@z

@x
Print `hello world` from a local sandbox using a Go program.
@y
Print `hello world` from a local sandbox using a Go program.
@z

@x
{{< copy-as-prompt description="Give this prompt to your coding agent to check your setup and run your first command in a local sandbox." >}}
Help me run my first command in a local Docker sandbox using the
Docker Sandboxes Go SDK.
@y
{{< copy-as-prompt description="Give this prompt to your coding agent to check your setup and run your first command in a local sandbox." >}}
Help me run my first command in a local Docker sandbox using the
Docker Sandboxes Go SDK.
@z

@x
Check for sbx v0.56.0 or later and Go. Use the local setup guide to help
me install or sign in if needed. Ask before changing daemon settings
or restarting it.
{{< ref "../connect.md#local" >}}
@y
Check for sbx v0.56.0 or later and Go. Use the local setup guide to help
me install or sign in if needed. Ask before changing daemon settings
or restarting it.
{{< ref "../connect.md#local" >}}
@z

@x
Check whether this project uses `github.com/docker/sandbox-sdk/go`.
Ask before changing my project's dependencies. Follow these installation steps.
{{< ref "./_index.md#install-the-go-sdk" >}}
@y
Check whether this project uses `github.com/docker/sandbox-sdk/go`.
Ask before changing my project's dependencies. Follow these installation steps.
{{< ref "./_index.md#install-the-go-sdk" >}}
@z

@x
Use sandbox.CreateSandbox to create a disposable local sandbox
and run echo "hello world" with CombinedOutput. Follow this example.
{{< ref "./get-started.md#run-a-command-locally" >}}
@y
Use sandbox.CreateSandbox to create a disposable local sandbox
and run echo "hello world" with CombinedOutput. Follow this example.
{{< ref "./get-started.md#run-a-command-locally" >}}
@z

@x
Show me the output and exit status, then delete the sandbox you created.
Use the local daemon for the entire test.
{{< /copy-as-prompt >}}
@y
Show me the output and exit status, then delete the sandbox you created.
Use the local daemon for the entire test.
{{< /copy-as-prompt >}}
@z

@x
## Run a command locally
@y
## Run a command locally
@z

@x
[Set up the local daemon](../connect.md#local) with `sbx` v0.56.0 or later.
The SDK connects to that daemon by default and uses its Docker sign-in.
@y
[Set up the local daemon](../connect.md#local) with `sbx` v0.56.0 or later.
The SDK connects to that daemon by default and uses its Docker sign-in.
@z

@x
In an empty directory, run `go mod init hello-sandbox` and [install the Go SDK](_index.md#install-the-go-sdk).
Save the following program as `main.go`.
@y
In an empty directory, run `go mod init hello-sandbox` and [install the Go SDK](_index.md#install-the-go-sdk).
Save the following program as `main.go`.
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
    box, err := sandbox.CreateSandbox(ctx)
    if err != nil {
        panic(err)
    }
    defer box.Delete(ctx)
@y
    box, err := sandbox.CreateSandbox(ctx)
    if err != nil {
        panic(err)
    }
    defer box.Delete(ctx)
@z

@x
    output, err := box.Command("echo", "hello world").CombinedOutput(ctx)
    if err != nil {
        panic(err)
    }
    fmt.Print(string(output))
}
```
@y
    output, err := box.Command("echo", "hello world").CombinedOutput(ctx)
    if err != nil {
        panic(err)
    }
    fmt.Print(string(output))
}
```
@z

@x
Run `go run .` in the same directory. The program prints `hello world` and
deletes the sandbox when `main` exits.
@y
Run `go run .` in the same directory. The program prints `hello world` and
deletes the sandbox when `main` exits.
@z

@x
## Connect to Cloud
@y
## Connect to Cloud
@z

@x
To run the example in Cloud from your host, [create a Cloud client](../authentication.md#go-sdk).
Call `sandbox.SetDefaultClient(client)` before `sandbox.CreateSandbox`.
@y
To run the example in Cloud from your host, [create a Cloud client](../authentication.md#go-sdk).
Call `sandbox.SetDefaultClient(client)` before `sandbox.CreateSandbox`.
@z

@x
If you're developing inside a sandbox, try the
[Go example in the Sandboxes API kit](../authentication.md#access-the-cloud-api-from-a-sandbox).
It uses your host's Docker sign-in.
@y
If you're developing inside a sandbox, try the
[Go example in the Sandboxes API kit](../authentication.md#access-the-cloud-api-from-a-sandbox).
It uses your host's Docker sign-in.
@z

@x
Next, learn how to [collect background output](processes.md#start-a-job-and-collect-its-output)
or [mount a volume to keep files between runs](volumes.md).
@y
Next, learn how to [collect background output](processes.md#start-a-job-and-collect-its-output)
or [mount a volume to keep files between runs](volumes.md).
@z
