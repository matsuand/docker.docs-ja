%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Review or run a sample project in the web console
linkTitle: Explore a sample project
description: Review a sample project with a coding agent or build and preview it from a shell in a cloud sandbox, without setting up a local development environment.
keywords: docker sandboxes, get started, cloud sandboxes, shell, agents, ssh, vscode, cursor
@y
title: Review or run a sample project in the web console
linkTitle: Explore a sample project
description: Review a sample project with a coding agent or build and preview it from a shell in a cloud sandbox, without setting up a local development environment.
keywords: docker sandboxes, get started, cloud sandboxes, shell, agents, ssh, vscode, cursor
@z

@x
Use a cloud sandbox to review a project with a coding agent or build and run
an application from a shell, without setting up the project on your computer.
@y
Use a cloud sandbox to review a project with a coding agent or build and run
an application from a shell, without setting up the project on your computer.
@z

@x
You can complete either walkthrough in your browser. At the end, you'll
have a review or a running application to inspect, and you can choose
whether to keep the sandbox.
@y
You can complete either walkthrough in your browser. At the end, you'll
have a review or a running application to inspect, and you can choose
whether to keep the sandbox.
@z

@x
## Before you begin
@y
## Before you begin
@z

@x
Sign in with the individual Docker account you use for cloud sandboxes.
If you haven't subscribed, [choose a plan](../signup.md#choose-a-plan).
@y
Sign in with the individual Docker account you use for cloud sandboxes.
If you haven't subscribed, [choose a plan](../signup.md#choose-a-plan).
@z

@x
Both workflows use a public sample project, so you don't need a GitHub token.
Review the compute price and timer before launching. Choose **Stop** as the
timeout action to keep files. Closing the browser leaves the sandbox running. For pay-as-you-go compute,
charges continue until the sandbox stops or is removed.
@y
Both workflows use a public sample project, so you don't need a GitHub token.
Review the compute price and timer before launching. Choose **Stop** as the
timeout action to keep files. Closing the browser leaves the sandbox running. For pay-as-you-go compute,
charges continue until the sandbox stops or is removed.
@z

@x
## Choose a workflow
@y
## Choose a workflow
@z

@x
- [Use a coding agent](#use-a-coding-agent) to have Claude Code review a sample
  project and save its findings. Use Docker AI Models or an Anthropic API key.
- [Use a shell](#use-a-shell) to build and run the sample application and preview
  it in your browser. You don't need a model provider API key.
@y
- [Use a coding agent](#use-a-coding-agent) to have Claude Code review a sample
  project and save its findings. Use Docker AI Models or an Anthropic API key.
- [Use a shell](#use-a-shell) to build and run the sample application and preview
  it in your browser. You don't need a model provider API key.
@z

@x
## Use a coding agent
@y
## Use a coding agent
@z

@x
[Launch Claude Code](../start.md) with Docker AI Models or an Anthropic
API key. Allow access to GitHub so the agent can clone the public project.
If you use a custom policy, include your model provider too.
@y
[Launch Claude Code](../start.md) with Docker AI Models or an Anthropic
API key. Allow access to GitHub so the agent can clone the public project.
If you use a custom policy, include your model provider too.
@z

@x
When the sandbox is ready, its terminal opens with Claude Code.
@y
When the sandbox is ready, its terminal opens with Claude Code.
@z

@x
### Give the agent a task
@y
### Give the agent a task
@z

@x
Your local files aren't mounted in a cloud sandbox. Ask the agent to clone
and review a public sample project:
@y
Your local files aren't mounted in a cloud sandbox. Ask the agent to clone
and review a public sample project:
@z

@x
```text
Clone https://github.com/docker/welcome-to-docker.git into
/home/agent/workspace/project, then review the application.
Read the source, package.json, and Dockerfile. Don't modify the application
or install dependencies.
Write /home/agent/workspace/review.md with:
- A short explanation of what the application does.
- The commands defined in package.json for running and building it.
- An explanation of how the Dockerfile builds and serves the application.
- One small improvement you'd recommend, with the relevant file path.
Base the review on the files you read. Don't claim to have run the application.
Summarize your findings in your response.
```
@y
```text
Clone https://github.com/docker/welcome-to-docker.git into
/home/agent/workspace/project, then review the application.
Read the source, package.json, and Dockerfile. Don't modify the application
or install dependencies.
Write /home/agent/workspace/review.md with:
- A short explanation of what the application does.
- The commands defined in package.json for running and building it.
- An explanation of how the Dockerfile builds and serves the application.
- One small improvement you'd recommend, with the relevant file path.
Base the review on the files you read. Don't claim to have run the application.
Summarize your findings in your response.
```
@z

@x
The agent summarizes the project in the conversation and saves the review
at `/home/agent/workspace/review.md`. You can ask follow-up questions or give
it another task in the same session.
@y
The agent summarizes the project in the conversation and saves the review
at `/home/agent/workspace/review.md`. You can ask follow-up questions or give
it another task in the same session.
@z

@x
Continue to [keep your work](#keep-your-work).
@y
Continue to [keep your work](#keep-your-work).
@z

@x
## Use a shell
@y
## Use a shell
@z

@x
### Launch a shell
@y
### Launch a shell
@z

@x
The Shell kit starts a Bash shell without an agent.
@y
The Shell kit starts a Bash shell without an agent.
@z

@x
1. Open [the Docker Sandboxes web console](https://sandboxes.docker.com/) and
   select **+ New sandbox**.
2. Open the kit picker and choose **shell**.
3. If saved secrets or a GitHub token are selected, deselect them for this
   walkthrough. You don't need MCP tools either.
4. Check the [network policies](../policies.md#select-policies-for-a-sandbox).
   The build needs access to GitHub, Docker Hub, and npm. To use the
   **Balanced** preset, select **Balanced** and deselect **Open**.
   If **Open** is required, you can turn off **Always applied** for that
   policy on the **Policies** page. This changes the default for future
   launches across your account.
5. Review the compute price and timer, choose **Stop** as the timeout action,
   and select **Run**.
@y
1. Open [the Docker Sandboxes web console](https://sandboxes.docker.com/) and
   select **+ New sandbox**.
2. Open the kit picker and choose **shell**.
3. If saved secrets or a GitHub token are selected, deselect them for this
   walkthrough. You don't need MCP tools either.
4. Check the [network policies](../policies.md#select-policies-for-a-sandbox).
   The build needs access to GitHub, Docker Hub, and npm. To use the
   **Balanced** preset, select **Balanced** and deselect **Open**.
   If **Open** is required, you can turn off **Always applied** for that
   policy on the **Policies** page. This changes the default for future
   launches across your account.
5. Review the compute price and timer, choose **Stop** as the timeout action,
   and select **Run**.
@z

@x
When the sandbox is ready, its terminal opens with a Bash shell.
@y
When the sandbox is ready, its terminal opens with a Bash shell.
@z

@x
### Build and run an application
@y
### Build and run an application
@z

@x
Your local files aren't mounted in a cloud sandbox. In the browser terminal,
clone a public sample project:
@y
Your local files aren't mounted in a cloud sandbox. In the browser terminal,
clone a public sample project:
@z

@x
```console
$ git clone https://github.com/docker/welcome-to-docker.git project
$ cd project
```
@y
```console
$ git clone https://github.com/docker/welcome-to-docker.git project
$ cd project
```
@z

@x
The Shell kit includes Docker Engine. Build the application's container image:
@y
The Shell kit includes Docker Engine. Build the application's container image:
@z

@x
```console
$ docker build -t welcome-to-docker .
```
@y
```console
$ docker build -t welcome-to-docker .
```
@z

@x
The build installs the application's dependencies and compiles it inside the
sandbox. When it finishes, start a container and publish its port:
@y
The build installs the application's dependencies and compiles it inside the
sandbox. When it finishes, start a container and publish its port:
@z

@x
```console
$ docker run -d --name welcome-to-docker -p 3000:3000 welcome-to-docker
```
@y
```console
$ docker run -d --name welcome-to-docker -p 3000:3000 welcome-to-docker
```
@z

@x
### Preview the application
@y
### Preview the application
@z

@x
1. Select **Connect** on the sandbox's detail page.
2. Under **Connect via a Port**, enter `3000` and select **Open Port**.
3. Open the generated URL in your browser.
@y
1. Select **Connect** on the sandbox's detail page.
2. Under **Connect via a Port**, enter `3000` and select **Open Port**.
3. Open the generated URL in your browser.
@z

@x
You should see the Welcome to Docker application. The application runs in the
cloud sandbox, so you can try it without installing Docker or Node.js on your
computer.
@y
You should see the Welcome to Docker application. The application runs in the
cloud sandbox, so you can try it without installing Docker or Node.js on your
computer.
@z

@x
The generated URL is public, and Docker account authentication doesn't protect
it. Use only non-sensitive data. Close the port in **Connect** when you've
finished previewing, then reload the URL to confirm access is withdrawn.
For a complete sharing workflow, including checking access from a separate
browser session, follow [Share an application](share-app.md).
@y
The generated URL is public, and Docker account authentication doesn't protect
it. Use only non-sensitive data. Close the port in **Connect** when you've
finished previewing, then reload the URL to confirm access is withdrawn.
For a complete sharing workflow, including checking access from a separate
browser session, follow [Share an application](share-app.md).
@z

@x
Continue to [keep your work](#keep-your-work).
@y
Continue to [keep your work](#keep-your-work).
@z

@x
## Keep your work
@y
## Keep your work
@z

@x
To keep the report or build output on your computer,
[copy it out with the CLI](/manuals/sandboxes-cli/cloud/usage.md#transfer-files).
For source changes, commit and push to your repository. Pushing to GitHub
requires a [GitHub credential](../secrets.md#github-credential).
@y
To keep the report or build output on your computer,
[copy it out with the CLI](/manuals/sandboxes-cli/cloud/usage.md#transfer-files).
For source changes, commit and push to your repository. Pushing to GitHub
requires a [GitHub credential](../secrets.md#github-credential).
@z

@x
## Pause, keep running, or delete the sandbox
@y
## Pause, keep running, or delete the sandbox
@z

@x
Return to **Sandboxes**. If the agent has finished and you want to return
later, pause the sandbox and confirm its status is **Paused**. After
seven days of non-use, the [paused snapshot expires](../faq.md#how-long-is-a-paused-sandbox-snapshot-kept).
@y
Return to **Sandboxes**. If the agent has finished and you want to return
later, pause the sandbox and confirm its status is **Paused**. After
seven days of non-use, the [paused snapshot expires](../faq.md#how-long-is-a-paused-sandbox-snapshot-kept).
@z

@x
If the agent
is still working or you want the application to remain available, leave it
running and check **Time left**. Once you've saved your results, you can
delete the sandbox. See [Pause, resume, or delete a sandbox](../sandboxes.md#manage-the-lifecycle)
for the controls.
@y
If the agent
is still working or you want the application to remain available, leave it
running and check **Time left**. Once you've saved your results, you can
delete the sandbox. See [Pause, resume, or delete a sandbox](../sandboxes.md#manage-the-lifecycle)
for the controls.
@z

@x
## Next steps
@y
## Next steps
@z

@x
To run a task from your own terminal, follow the
[cloud CLI walkthrough](/manuals/sandboxes-cli/cloud/_index.md#get-started).
For programmatic workflows, see the
[Sandboxes API quickstart](/manuals/sandboxes-api/http-api/get-started.md).
@y
To run a task from your own terminal, follow the
[cloud CLI walkthrough](/manuals/sandboxes-cli/cloud/_index.md#get-started).
For programmatic workflows, see the
[Sandboxes API quickstart](/manuals/sandboxes-api/http-api/get-started.md).
@z

@x
Continue with a targeted workflow:
@y
Continue with a targeted workflow:
@z

@x
- [Share an application](share-app.md) through a public URL.
- [Develop remotely](remote-development.md) with VS Code or Cursor.
- [Continue local work in the cloud](local-handoff.md) and retrieve the results.
@y
- [Share an application](share-app.md) through a public URL.
- [Develop remotely](remote-development.md) with VS Code or Cursor.
- [Continue local work in the cloud](local-handoff.md) and retrieve the results.
@z
