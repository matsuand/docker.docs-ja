%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Get started with the Sandboxes SDK
linkTitle: Get started
description: Run your first command in a local sandbox using the Go or TypeScript SDK.
keywords: Docker Sandboxes, Go SDK, TypeScript SDK, local sandbox, quickstart
@y
title: Get started with the Sandboxes SDK
linkTitle: Get started
description: Run your first command in a local sandbox using the Go or TypeScript SDK.
keywords: Docker Sandboxes, Go SDK, TypeScript SDK, local sandbox, quickstart
@z

@x
Print `hello world` from a local sandbox, then delete the sandbox.
@y
Print `hello world` from a local sandbox, then delete the sandbox.
@z

@x
{{< copy-as-prompt description="Give this prompt to your coding agent to check your setup and run your first command in a local sandbox." >}}
Help me run my first command in a local Docker sandbox using the
Docker Sandboxes SDK. Ask me to choose Go or TypeScript.
@y
{{< copy-as-prompt description="Give this prompt to your coding agent to check your setup and run your first command in a local sandbox." >}}
Help me run my first command in a local Docker sandbox using the
Docker Sandboxes SDK. Ask me to choose Go or TypeScript.
@z

@x
Check for sbx v0.56.0 or later and the runtime for my language.
Use the local setup guide to help me install or sign in if needed. Ask before changing daemon settings
or restarting it.
{{< ref "../connect.md#local" >}}
@y
Check for sbx v0.56.0 or later and the runtime for my language.
Use the local setup guide to help me install or sign in if needed. Ask before changing daemon settings
or restarting it.
{{< ref "../connect.md#local" >}}
@z

@x
Check whether this project uses the SDK for my language.
Ask before changing my project's dependencies. Follow these installation steps.
{{< ref "./_index.md#install-the-sdk" >}}
@y
Check whether this project uses the SDK for my language.
Ask before changing my project's dependencies. Follow these installation steps.
{{< ref "./_index.md#install-the-sdk" >}}
@z

@x
Create a disposable local sandbox. Run echo "hello world" and print the
output. Follow this example.
{{< ref "./get-started.md#run-a-command-locally" >}}
@y
Create a disposable local sandbox. Run echo "hello world" and print the
output. Follow this example.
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
The daemon uses your Docker sign-in.
@y
[Set up the local daemon](../connect.md#local) with `sbx` v0.56.0 or later.
The daemon uses your Docker sign-in.
@z

@x
{{< tabs group="sandboxes-sdk" persist=true >}}
{{< tab name="Go" >}}
@y
{{< tabs group="sandboxes-sdk" persist=true >}}
{{< tab name="Go" >}}
@z

@x
In an empty directory, run `go mod init hello-sandbox` and [install the Go SDK](_index.md#install-the-sdk).
Save the following program as `main.go`.
@y
In an empty directory, run `go mod init hello-sandbox` and [install the Go SDK](_index.md#install-the-sdk).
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
{{< /tab >}}
{{< tab name="TypeScript" >}}
@y
{{< /tab >}}
{{< tab name="TypeScript" >}}
@z

@x
In an empty directory, create an ES module project. Install the SDK and
`tsx` to run TypeScript.
@y
In an empty directory, create an ES module project. Install the SDK and
`tsx` to run TypeScript.
@z

@x
```console
$ npm init -y
$ npm pkg set type=module
$ npm install @docker/sandbox-sdk
$ npm install --save-dev tsx
```
@y
```console
$ npm init -y
$ npm pkg set type=module
$ npm install @docker/sandbox-sdk
$ npm install --save-dev tsx
```
@z

@x
Save the following program as `main.ts`.
@y
Save the following program as `main.ts`.
@z

@x
```typescript
import { Client } from "@docker/sandbox-sdk";
@y
```typescript
import { Client } from "@docker/sandbox-sdk";
@z

@x
const client = Client.local();
@y
const client = Client.local();
@z

@x
await using sandbox = await client.sandboxes.create();
@y
await using sandbox = await client.sandboxes.create();
@z

@x
const { stdout } = await sandbox.execFile("echo", ["hello world"]);
process.stdout.write(stdout);
```
@y
const { stdout } = await sandbox.execFile("echo", ["hello world"]);
process.stdout.write(stdout);
```
@z

@x
Run `npx tsx main.ts`. The program prints `hello world`. With `await using`,
the SDK deletes the sandbox when `sandbox` goes out of scope, even if
the command throws an error.
@y
Run `npx tsx main.ts`. The program prints `hello world`. With `await using`,
the SDK deletes the sandbox when `sandbox` goes out of scope, even if
the command throws an error.
@z

@x
If your toolchain doesn't support `await using`, declare the sandbox with
`const` and call `await sandbox.delete()` in a `finally` block.
@y
If your toolchain doesn't support `await using`, declare the sandbox with
`const` and call `await sandbox.delete()` in a `finally` block.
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
To run the example in Cloud from your host, [create a Cloud client](../authentication.md#sdk).
@y
To run the example in Cloud from your host, [create a Cloud client](../authentication.md#sdk).
@z

@x
{{< tabs group="sandboxes-sdk" persist=true >}}
{{< tab name="Go" >}}
@y
{{< tabs group="sandboxes-sdk" persist=true >}}
{{< tab name="Go" >}}
@z

@x
Call `sandbox.SetDefaultClient(client)` before `sandbox.CreateSandbox`.
@y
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
{{< /tab >}}
{{< tab name="TypeScript" >}}
@y
{{< /tab >}}
{{< tab name="TypeScript" >}}
@z

@x
Replace `const client = Client.local();` with the Cloud client declaration.
Keep the same sandbox creation, command, and cleanup code.
@y
Replace `const client = Client.local();` with the Cloud client declaration.
Keep the same sandbox creation, command, and cleanup code.
@z

@x
{{< /tab >}}
{{< /tabs >}}
@y
{{< /tab >}}
{{< /tabs >}}
@z

@x
Next, learn how to [collect background output](processes.md#start-a-job-and-collect-its-output)
or [mount a volume to keep files between runs](volumes.md).
@y
Next, learn how to [collect background output](processes.md#start-a-job-and-collect-its-output)
or [mount a volume to keep files between runs](volumes.md).
@z
