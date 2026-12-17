%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Processes and output
linkTitle: Processes and output
description: Run commands, collect or stream output, and attach to a terminal.
keywords: Docker Sandboxes, command execution, process output, WebSocket, Go SDK
@y
title: Processes and output
linkTitle: Processes and output
description: Run commands, collect or stream output, and attach to a terminal.
keywords: Docker Sandboxes, command execution, process output, WebSocket, Go SDK
@z

@x
Once you have a [running sandbox](lifecycle.md#create-and-find-a-sandbox),
use `box.Command` to specify the program and its arguments. Choose how to run
it based on when you need the output.
@y
Once you have a [running sandbox](lifecycle.md#create-and-find-a-sandbox),
use `box.Command` to specify the program and its arguments. Choose how to run
it based on when you need the output.
@z

@x
| What you need | Go SDK |
| --- | --- |
| Read stdout when the command finishes | `Cmd.Output` |
| Capture stdout and stderr together | `Cmd.CombinedOutput` |
| Stream output as the command runs | `Cmd.Run` with `Cmd.Stdout` and `Cmd.Stderr` |
| Start a job and read its output later | `Cmd.Start` and `Process.ReadOutput` |
| Find and stop a job | `Sandbox.Processes` and `Process.Signal` |
| Follow a running job | `Process.FollowOutput` |
| Use an interactive terminal | `Cmd.Run` with `WithProcessConsole` or `Process.AttachConsole` |
@y
| What you need | Go SDK |
| --- | --- |
| Read stdout when the command finishes | `Cmd.Output` |
| Capture stdout and stderr together | `Cmd.CombinedOutput` |
| Stream output as the command runs | `Cmd.Run` with `Cmd.Stdout` and `Cmd.Stderr` |
| Start a job and read its output later | `Cmd.Start` and `Process.ReadOutput` |
| Find and stop a job | `Sandbox.Processes` and `Process.Signal` |
| Follow a running job | `Process.FollowOutput` |
| Use an interactive terminal | `Cmd.Run` with `WithProcessConsole` or `Process.AttachConsole` |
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
### Interpret local exit codes
@y
### Interpret local exit codes
@z

@x
If a command fails to start, the local daemon reports `126` for an unknown
user or `127` for other startup failures. A command that ran can also return
either code. Check the `Reason` and `Stderr` fields of `sandbox.ExitError`
when available before concluding that a command is missing.
@y
If a command fails to start, the local daemon reports `126` for an unknown
user or `127` for other startup failures. A command that ran can also return
either code. Check the `Reason` and `Stderr` fields of `sandbox.ExitError`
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
After you [reconnect to the sandbox](lifecycle.md#create-and-find-a-sandbox),
list the running timers. Several processes can share a tag, so use the
process ID to choose which one to stop.
@y
After you [reconnect to the sandbox](lifecycle.md#create-and-find-a-sandbox),
list the running timers. Several processes can share a tag, so use the
process ID to choose which one to stop.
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
Pass the ID you chose as `id`. Send `SIGTERM` to ask the process to exit,
then wait for it to finish.
@y
Pass the ID you chose as `id`. Send `SIGTERM` to ask the process to exit,
then wait for it to finish.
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
The [nohup sample](https://github.com/docker/sandbox-sdk-samples/tree/main/cmd/nohup)
shows how to start a job and check its logs from a later invocation.
@y
The [nohup sample](https://github.com/docker/sandbox-sdk-samples/tree/main/cmd/nohup)
shows how to start a job and check its logs from a later invocation.
@z

@x
## Stream output as it arrives
@y
## Stream output as it arrives
@z

@x
For a new command, set `Stdout` and `Stderr` and call `Run`. The SDK writes each
stream to its writer as output arrives. `Run` waits for the command to finish
and returns an `*sandbox.ExitError` on a nonzero exit.
@y
For a new command, set `Stdout` and `Stderr` and call `Run`. The SDK writes each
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
