%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Processes and output
linkTitle: Processes and output
description: Run commands, collect or stream output, and attach to a terminal.
keywords: Docker Sandboxes, command execution, process output, WebSocket, Go SDK, TypeScript SDK
@y
title: Processes and output
linkTitle: Processes and output
description: Run commands, collect or stream output, and attach to a terminal.
keywords: Docker Sandboxes, command execution, process output, WebSocket, Go SDK, TypeScript SDK
@z

@x
Once you have a [running sandbox](lifecycle.md#create-and-find-a-sandbox),
choose how to run a command based on when you need the output.
@y
Once you have a [running sandbox](lifecycle.md#create-and-find-a-sandbox),
choose how to run a command based on when you need the output.
@z

@x
| What you need | Go | TypeScript |
| --- | --- | --- |
| Read stdout when the command finishes | `Cmd.Output` | `sandbox.execFile()` |
| Capture stdout and stderr together | `Cmd.CombinedOutput` | `sandbox.command(...).combinedOutput()` |
| Stream output as the command runs | `Cmd.Run` with `Cmd.Stdout` and `Cmd.Stderr` | `command.run()` |
| Start a job and read its output later | `Cmd.Start` and `Process.ReadOutput` | `command.start()` and `job.readOutput()` |
| Find and stop a job | `Sandbox.Processes` and `Process.Signal` | `sandbox.processes()` and `job.signal()` |
| Follow a running job | `Process.FollowOutput` | `job.followOutput()` |
| Use an interactive terminal | `Cmd.Run` with `WithProcessConsole` or `Process.AttachConsole` | `command.run({ console })` |
@y
| What you need | Go | TypeScript |
| --- | --- | --- |
| Read stdout when the command finishes | `Cmd.Output` | `sandbox.execFile()` |
| Capture stdout and stderr together | `Cmd.CombinedOutput` | `sandbox.command(...).combinedOutput()` |
| Stream output as the command runs | `Cmd.Run` with `Cmd.Stdout` and `Cmd.Stderr` | `command.run()` |
| Start a job and read its output later | `Cmd.Start` and `Process.ReadOutput` | `command.start()` and `job.readOutput()` |
| Find and stop a job | `Sandbox.Processes` and `Process.Signal` | `sandbox.processes()` and `job.signal()` |
| Follow a running job | `Process.FollowOutput` | `job.followOutput()` |
| Use an interactive terminal | `Cmd.Run` with `WithProcessConsole` or `Process.AttachConsole` | `command.run({ console })` |
@z

@x
If the sandbox is stopped, even listing processes can
[start it again](lifecycle.md#check-a-stopped-sandbox).
@y
If the sandbox is stopped, even listing processes can
[start it again](lifecycle.md#check-a-stopped-sandbox).
@z

@x
## Run a short command
@y
## Run a short command
@z

@x
{{< tabs group="sandboxes-sdk" persist=true >}}
{{< tab name="Go" >}}
@y
{{< tabs group="sandboxes-sdk" persist=true >}}
{{< tab name="Go" >}}
@z

@x
`Output` waits for the command to finish and returns its standard output.
@y
`Output` waits for the command to finish and returns its standard output.
@z

@x
```go
out, err := box.Command("echo", "hello from the sandbox").Output(ctx)
if err != nil {
    return err
}
fmt.Print(string(out))
```
@y
```go
out, err := box.Command("echo", "hello from the sandbox").Output(ctx)
if err != nil {
    return err
}
fmt.Print(string(out))
```
@z

@x
If the command exits with a nonzero status, `Output` returns a
`*sandbox.ExitError` with the exit code and captured stderr. To collect both
streams in one byte slice, use `CombinedOutput` as in the
[quickstart](get-started.md#run-a-command-locally).
@y
If the command exits with a nonzero status, `Output` returns a
`*sandbox.ExitError` with the exit code and captured stderr. To collect both
streams in one byte slice, use `CombinedOutput` as in the
[quickstart](get-started.md#run-a-command-locally).
@z

@x
`Output`, `CombinedOutput`, and `Run` use a WebSocket connection. If your
proxy blocks WebSockets, use `Start` and `ReadOutput` to run a command over HTTP.
@y
`Output`, `CombinedOutput`, and `Run` use a WebSocket connection. If your
proxy blocks WebSockets, use `Start` and `ReadOutput` to run a command over HTTP.
@z

@x
{{< /tab >}}
{{< tab name="TypeScript" >}}
@y
{{< /tab >}}
{{< tab name="TypeScript" >}}
@z

@x
Use `execFile` to run a program without a shell and wait for its output.
@y
Use `execFile` to run a program without a shell and wait for its output.
@z

@x
```typescript
const { stdout } = await sandbox.execFile("echo", ["hello from the sandbox"]);
process.stdout.write(stdout);
```
@y
```typescript
const { stdout } = await sandbox.execFile("echo", ["hello from the sandbox"]);
process.stdout.write(stdout);
```
@z

@x
On a nonzero exit, `execFile` throws a `ProcessExitError` with `exitCode`
and captured `stderr`. If a nonzero exit is an expected result, use
`sandbox.exec()` to get `exitCode`, `stdout`, and `stderr` in the result.
Both methods use WebSockets. If your proxy blocks WebSockets, use
`start` and `readOutput` over HTTP.
@y
On a nonzero exit, `execFile` throws a `ProcessExitError` with `exitCode`
and captured `stderr`. If a nonzero exit is an expected result, use
`sandbox.exec()` to get `exitCode`, `stdout`, and `stderr` in the result.
Both methods use WebSockets. If your proxy blocks WebSockets, use
`start` and `readOutput` over HTTP.
@z

@x
{{< /tab >}}
{{< /tabs >}}
@y
{{< /tab >}}
{{< /tabs >}}
@z

@x
### Interpret local exit codes
@y
### Interpret local exit codes
@z

@x
If a command fails to start, the local daemon reports `126` for an unknown
user or `127` for other startup failures. A command that ran can also return
either code. Check the exit reason and standard error
when available before concluding that a command is missing.
@y
If a command fails to start, the local daemon reports `126` for an unknown
user or `127` for other startup failures. A command that ran can also return
either code. Check the exit reason and standard error
when available before concluding that a command is missing.
@z

@x
An exit code of `-1` means the daemon couldn't determine how the process
ended. This can happen if you stop a local sandbox while the process runs.
@y
An exit code of `-1` means the daemon couldn't determine how the process
ended. This can happen if you stop a local sandbox while the process runs.
@z

@x
## Start a job and collect its output
@y
## Start a job and collect its output
@z

@x
Keep the sandbox and process IDs if another client needs to collect the
result. This example starts a job that prints two lines, waits for it to
finish, and reads its output from the beginning.
@y
Keep the sandbox and process IDs if another client needs to collect the
result. This example starts a job that prints two lines, waits for it to
finish, and reads its output from the beginning.
@z

@x
{{< tabs group="sandboxes-sdk" persist=true >}}
{{< tab name="Go" >}}
@y
{{< tabs group="sandboxes-sdk" persist=true >}}
{{< tab name="Go" >}}
@z

@x
```go
process, err := box.Command("sh", "-c", "echo first; sleep 2; echo second").Start(ctx)
if err != nil {
    return err
}
if _, err := process.Wait(ctx); err != nil {
    return err
}
output, err := process.ReadOutput(ctx, 0)
if err != nil {
    return err
}
fmt.Print(string(output.Stdout()))
```
@y
```go
process, err := box.Command("sh", "-c", "echo first; sleep 2; echo second").Start(ctx)
if err != nil {
    return err
}
if _, err := process.Wait(ctx); err != nil {
    return err
}
output, err := process.ReadOutput(ctx, 0)
if err != nil {
    return err
}
fmt.Print(string(output.Stdout()))
```
@z

@x
You can also call `ReadOutput` while the job runs. Start at cursor zero and
pass the returned `Position` to the next call. Continue until the process
has exited and you've read the remaining output. If the requested output
is no longer available, the SDK returns `ErrOutputLost`.
@y
You can also call `ReadOutput` while the job runs. Start at cursor zero and
pass the returned `Position` to the next call. Continue until the process
has exited and you've read the remaining output. If the requested output
is no longer available, the SDK returns `ErrOutputLost`.
@z

@x
{{< /tab >}}
{{< tab name="TypeScript" >}}
@y
{{< /tab >}}
{{< tab name="TypeScript" >}}
@z

@x
Use `start` to get a process handle. When the job exits, `job.wait()`
returns an object with an `exitCode` field, even when the code is nonzero.
@y
Use `start` to get a process handle. When the job exits, `job.wait()`
returns an object with an `exitCode` field, even when the code is nonzero.
@z

@x
```typescript
const command = sandbox.command("sh", "-c", "echo first; sleep 2; echo second");
const job = await command.start();
@y
```typescript
const command = sandbox.command("sh", "-c", "echo first; sleep 2; echo second");
const job = await command.start();
@z

@x
const { exitCode } = await job.wait();
const output = await job.readOutput();
@y
const { exitCode } = await job.wait();
const output = await job.readOutput();
@z

@x
process.stdout.write(output.stdout());
process.stderr.write(output.stderr());
console.log("Exit code:", exitCode);
```
@y
process.stdout.write(output.stdout());
process.stderr.write(output.stderr());
console.log("Exit code:", exitCode);
```
@z

@x
To read output while the job runs, pass `{ resumeFrom: output.position }`
to the next `readOutput` call. Continue until `output.exited` is set.
If the requested output is no longer available, the SDK throws
`ProcessOutputLostError`.
@y
To read output while the job runs, pass `{ resumeFrom: output.position }`
to the next `readOutput` call. Continue until `output.exited` is set.
If the requested output is no longer available, the SDK throws
`ProcessOutputLostError`.
@z

@x
{{< /tab >}}
{{< /tabs >}}
@y
{{< /tab >}}
{{< /tabs >}}
@z

@x
## Find and stop a background job
@y
## Find and stop a background job
@z

@x
If you plan to reconnect to a sandbox later, tag the job when you start it.
This example starts a five-minute timer.
@y
If you plan to reconnect to a sandbox later, tag the job when you start it.
This example starts a five-minute timer.
@z

@x
{{< tabs group="sandboxes-sdk" persist=true >}}
{{< tab name="Go" >}}
@y
{{< tabs group="sandboxes-sdk" persist=true >}}
{{< tab name="Go" >}}
@z

@x
```go
job, err := box.Command("sleep", "300").Start(ctx, sandbox.WithProcessTag("timer"))
if err != nil {
    return err
}
fmt.Println(job.ID())
```
@y
```go
job, err := box.Command("sleep", "300").Start(ctx, sandbox.WithProcessTag("timer"))
if err != nil {
    return err
}
fmt.Println(job.ID())
```
@z

@x
{{< /tab >}}
{{< tab name="TypeScript" >}}
@y
{{< /tab >}}
{{< tab name="TypeScript" >}}
@z

@x
```typescript
const job = await sandbox.command("sleep", "300").start({ tag: "timer" });
console.log(job.id);
```
@y
```typescript
const job = await sandbox.command("sleep", "300").start({ tag: "timer" });
console.log(job.id);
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
After you [reconnect to the sandbox](lifecycle.md#create-and-find-a-sandbox),
list the running timers. Several processes can share a tag, so use the
process ID to choose which one to stop.
@y
After you [reconnect to the sandbox](lifecycle.md#create-and-find-a-sandbox),
list the running timers. Several processes can share a tag, so use the
process ID to choose which one to stop.
@z

@x
{{< tabs group="sandboxes-sdk" persist=true >}}
{{< tab name="Go" >}}
@y
{{< tabs group="sandboxes-sdk" persist=true >}}
{{< tab name="Go" >}}
@z

@x
```go
for job, err := range box.Processes(ctx, sandbox.ListProcessesOptions{
    Tag:    "timer",
    Status: sandbox.ProcessStatusRunning,
}) {
    if err != nil {
        return err
    }
    fmt.Println(job.ID())
}
```
@y
```go
for job, err := range box.Processes(ctx, sandbox.ListProcessesOptions{
    Tag:    "timer",
    Status: sandbox.ProcessStatusRunning,
}) {
    if err != nil {
        return err
    }
    fmt.Println(job.ID())
}
```
@z

@x
{{< /tab >}}
{{< tab name="TypeScript" >}}
@y
{{< /tab >}}
{{< tab name="TypeScript" >}}
@z

@x
```typescript
for await (const job of sandbox.processes({ tag: "timer", status: "running" })) {
  console.log(job.id);
}
```
@y
```typescript
for await (const job of sandbox.processes({ tag: "timer", status: "running" })) {
  console.log(job.id);
}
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
Use the selected process ID to send `SIGTERM`, then wait for the process
to exit.
@y
Use the selected process ID to send `SIGTERM`, then wait for the process
to exit.
@z

@x
{{< tabs group="sandboxes-sdk" persist=true >}}
{{< tab name="Go" >}}
@y
{{< tabs group="sandboxes-sdk" persist=true >}}
{{< tab name="Go" >}}
@z

@x
```go
job, err := box.Process(ctx, id)
if err != nil {
    return err
}
if err := job.Signal(ctx, sandbox.SignalTerm); err != nil {
    return err
}
_, err = job.Wait(ctx)
return err
```
@y
```go
job, err := box.Process(ctx, id)
if err != nil {
    return err
}
if err := job.Signal(ctx, sandbox.SignalTerm); err != nil {
    return err
}
_, err = job.Wait(ctx)
return err
```
@z

@x
The Go [nohup sample](https://github.com/docker/sandbox-sdk-samples/tree/main/cmd/nohup)
shows how to start a job and check its logs from a later invocation.
@y
The Go [nohup sample](https://github.com/docker/sandbox-sdk-samples/tree/main/cmd/nohup)
shows how to start a job and check its logs from a later invocation.
@z

@x
{{< /tab >}}
{{< tab name="TypeScript" >}}
@y
{{< /tab >}}
{{< tab name="TypeScript" >}}
@z

@x
```typescript
const job = await sandbox.process(processId);
await job.signal("term");
await job.wait();
```
@y
```typescript
const job = await sandbox.process(processId);
await job.signal("term");
await job.wait();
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
## Stream output as it arrives
@y
## Stream output as it arrives
@z

@x
{{< tabs group="sandboxes-sdk" persist=true >}}
{{< tab name="Go" >}}
@y
{{< tabs group="sandboxes-sdk" persist=true >}}
{{< tab name="Go" >}}
@z

@x
To stream a command's output, set `Stdout` and `Stderr` and call `Run`. The SDK writes each
stream to its writer as output arrives. `Run` waits for the command to finish
and returns an `*sandbox.ExitError` on a nonzero exit.
@y
To stream a command's output, set `Stdout` and `Stderr` and call `Run`. The SDK writes each
stream to its writer as output arrives. `Run` waits for the command to finish
and returns an `*sandbox.ExitError` on a nonzero exit.
@z

@x
```go
cmd := box.Command("sh", "-c", "echo first; sleep 2; echo second")
cmd.Stdout, cmd.Stderr = os.Stdout, os.Stderr
return cmd.Run(ctx)
```
@y
```go
cmd := box.Command("sh", "-c", "echo first; sleep 2; echo second")
cmd.Stdout, cmd.Stderr = os.Stdout, os.Stderr
return cmd.Run(ctx)
```
@z

@x
For a process you've already started, get a handle from `Start` or
`box.Process(ctx, id)` and call `FollowOutput`. Pass `0` to read from the beginning,
or pass a position returned by `ReadOutput` to continue from there.
@y
For a process you've already started, get a handle from `Start` or
`box.Process(ctx, id)` and call `FollowOutput`. Pass `0` to read from the beginning,
or pass a position returned by `ReadOutput` to continue from there.
@z

@x
```go
output := process.FollowOutput(ctx, 0)
defer output.Close()
@y
```go
output := process.FollowOutput(ctx, 0)
defer output.Close()
@z

@x
_, err := io.Copy(os.Stdout, output)
return err
```
@y
_, err := io.Copy(os.Stdout, output)
return err
```
@z

@x
Pass `sandbox.OutputStreamStdout` as a third argument to follow stdout only.
Use `process.Wait` to get the exit status. Both streaming examples use the
process WebSocket and return an error that matches `sandbox.ErrNotSupported`
if the deployment doesn't support it.
@y
Pass `sandbox.OutputStreamStdout` as a third argument to follow stdout only.
Use `process.Wait` to get the exit status. Both streaming examples use the
process WebSocket and return an error that matches `sandbox.ErrNotSupported`
if the deployment doesn't support it.
@z

@x
{{< /tab >}}
{{< tab name="TypeScript" >}}
@y
{{< /tab >}}
{{< tab name="TypeScript" >}}
@z

@x
Pass the output streams to `run` when you start a command. The promise
rejects with a `ProcessExitError` on a nonzero exit.
@y
Pass the output streams to `run` when you start a command. The promise
rejects with a `ProcessExitError` on a nonzero exit.
@z

@x
```typescript
const command = sandbox.command("sh", "-c", "echo first; sleep 2; echo second");
await command.run({ stdout: process.stdout, stderr: process.stderr });
```
@y
```typescript
const command = sandbox.command("sh", "-c", "echo first; sleep 2; echo second");
await command.run({ stdout: process.stdout, stderr: process.stderr });
```
@z

@x
For an existing process, use its ID to follow output from the beginning
or pass the position from `readOutput` as `resumeFrom` to continue.
@y
For an existing process, use its ID to follow output from the beginning
or pass the position from `readOutput` as `resumeFrom` to continue.
@z

@x
```typescript
import { once } from "node:events";
@y
```typescript
import { once } from "node:events";
@z

@x
const job = await sandbox.process(processId);
@y
const job = await sandbox.process(processId);
@z

@x
for await (const chunk of job.followOutput({ resumeFrom: "0" })) {
  const stream = chunk.stream === "stderr" ? process.stderr : process.stdout;
  if (!stream.write(chunk.data)) {
    await once(stream, "drain");
  }
}
```
@y
for await (const chunk of job.followOutput({ resumeFrom: "0" })) {
  const stream = chunk.stream === "stderr" ? process.stderr : process.stdout;
  if (!stream.write(chunk.data)) {
    await once(stream, "drain");
  }
}
```
@z

@x
Use `await job.wait()` to get the exit status. Both streaming examples
require WebSocket support.
@y
Use `await job.wait()` to get the exit status. Both streaming examples
require WebSocket support.
@z

@x
{{< /tab >}}
{{< /tabs >}}
@y
{{< /tab >}}
{{< /tabs >}}
@z

@x
## Attach to a terminal
@y
## Attach to a terminal
@z

@x
Use a pseudo-terminal for commands that need terminal input or resize events.
This example runs a shell with the current terminal.
@y
Use a pseudo-terminal for commands that need terminal input or resize events.
This example runs a shell with the current terminal.
@z

@x
{{< tabs group="sandboxes-sdk" persist=true >}}
{{< tab name="Go" >}}
@y
{{< tabs group="sandboxes-sdk" persist=true >}}
{{< tab name="Go" >}}
@z

@x
```go
cmd := box.Command("sh")
return cmd.Run(ctx, sandbox.WithProcessConsole(sandbox.CurrentConsole()))
```
@y
```go
cmd := box.Command("sh")
return cmd.Run(ctx, sandbox.WithProcessConsole(sandbox.CurrentConsole()))
```
@z

@x
To handle input and output in your application, use `Process.Attach`.
If the connection drops, reconnect from the last output position. Use
`OutputChunked` to track positions, and treat any input in flight when the
connection dropped as potentially lost.
@y
To handle input and output in your application, use `Process.Attach`.
If the connection drops, reconnect from the last output position. Use
`OutputChunked` to track positions, and treat any input in flight when the
connection dropped as potentially lost.
@z

@x
{{< /tab >}}
{{< tab name="TypeScript" >}}
@y
{{< /tab >}}
{{< tab name="TypeScript" >}}
@z

@x
```typescript
import { currentConsole } from "@docker/sandbox-sdk";
@y
```typescript
import { currentConsole } from "@docker/sandbox-sdk";
@z

@x
await sandbox.command("sh").run({ console: currentConsole() });
```
@y
await sandbox.command("sh").run({ console: currentConsole() });
```
@z

@x
To handle input and output in your application, call `await job.attach()`.
Track `streamSequence` on output events and pass the last sequence as
`resumeFrom` when reconnecting. Input in flight when the connection drops
can be lost.
@y
To handle input and output in your application, call `await job.attach()`.
Track `streamSequence` on output events and pass the last sequence as
`resumeFrom` when reconnecting. Input in flight when the connection drops
can be lost.
@z

@x
{{< /tab >}}
{{< /tabs >}}
@y
{{< /tab >}}
{{< /tabs >}}
@z
