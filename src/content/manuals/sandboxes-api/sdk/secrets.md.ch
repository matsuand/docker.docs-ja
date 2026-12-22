%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

% __SUBDIR__ 対応

@x
title: Secrets and workload credentials
linkTitle: Secrets
description: Store a workload credential, bind it to a kit, and manage its lifetime.
keywords: Docker Sandboxes, secrets, credentials, Go SDK, TypeScript SDK
@y
title: Secrets and workload credentials
linkTitle: Secrets
description: Store a workload credential, bind it to a kit, and manage its lifetime.
keywords: Docker Sandboxes, secrets, credentials, Go SDK, TypeScript SDK
@z

@x
Give a workload the credentials it needs by binding a secret to a service
declared by its kit. The sandbox receives the credential when it starts.
[Resolve the kits](environments.md#preview-a-composition) to check which
service names they declare.
@y
Give a workload the credentials it needs by binding a secret to a service
declared by its kit. The sandbox receives the credential when it starts.
[Resolve the kits](environments.md#preview-a-composition) to check which
service names they declare.
@z

@x
Store a secret if you need to reuse it or manage it separately from the
sandbox. Where supported, you can attach an inline secret that belongs to
the sandbox and is deleted with it.
@y
Store a secret if you need to reuse it or manage it separately from the
sandbox. Where supported, you can attach an inline secret that belongs to
the sandbox and is deleted with it.
@z

@x
## Store and bind a token
@y
## Store and bind a token
@z

@x
The GitHub CLI mixin declares a service named `github`. If you already have
a secret for that service, creating another can return `409 Conflict` even
with a different name. Reuse the existing secret ID or omit credentials
to let the SDK bind the default secret where supported.
@y
The GitHub CLI mixin declares a service named `github`. If you already have
a secret for that service, creating another can return `409 Conflict` even
with a different name. Reuse the existing secret ID or omit credentials
to let the SDK bind the default secret where supported.
@z

@x
If you need to create a secret, export your GitHub token as `GH_TOKEN` and
choose a unique secret name. This example creates the secret and passes
its ID when creating the sandbox.
@y
If you need to create a secret, export your GitHub token as `GH_TOKEN` and
choose a unique secret name. This example creates the secret and passes
its ID when creating the sandbox.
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
secret, err := client.Secrets.Create(ctx, "github-token",
    sandbox.TokenMaterial("github", os.Getenv("GH_TOKEN")),
)
if err != nil {
    return err
}
box, err := client.Sandboxes.Create(ctx,
    sandbox.WithSpecKit("sbx/claude"),
    sandbox.WithSpecKit("sbx/github-cli"),
    sandbox.WithSpecCredential("github", secret.ID()),
)
if err != nil {
    return err
}
fmt.Println(box.ID())
```
@y
```go
secret, err := client.Secrets.Create(ctx, "github-token",
    sandbox.TokenMaterial("github", os.Getenv("GH_TOKEN")),
)
if err != nil {
    return err
}
box, err := client.Sandboxes.Create(ctx,
    sandbox.WithSpecKit("sbx/claude"),
    sandbox.WithSpecKit("sbx/github-cli"),
    sandbox.WithSpecCredential("github", secret.ID()),
)
if err != nil {
    return err
}
fmt.Println(box.ID())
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
import { tokenMaterial } from "@docker/sandbox-sdk";
@y
```typescript
import { tokenMaterial } from "@docker/sandbox-sdk";
@z

@x
const token = process.env.GH_TOKEN;
@y
const token = process.env.GH_TOKEN;
@z

@x
if (!token) {
  throw new Error("Set GH_TOKEN");
}
@y
if (!token) {
  throw new Error("Set GH_TOKEN");
}
@z

@x
const secret = await client.secrets.create(
  "github-token",
  tokenMaterial("github", token),
);
console.log("Secret ID:", secret.id);
@y
const secret = await client.secrets.create(
  "github-token",
  tokenMaterial("github", token),
);
console.log("Secret ID:", secret.id);
@z

@x
const sandbox = await client.sandboxes.create({
  kits: ["sbx/claude", "sbx/github-cli"],
  credentials: [{ service: "github", secretId: secret.id }],
});
console.log("Sandbox ID:", sandbox.id);
```
@y
const sandbox = await client.sandboxes.create({
  kits: ["sbx/claude", "sbx/github-cli"],
  credentials: [{ service: "github", secretId: secret.id }],
});
console.log("Sandbox ID:", sandbox.id);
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
If sandbox creation fails, use the stored secret ID when you retry.
@y
If sandbox creation fails, use the stored secret ID when you retry.
@z

@x
If you omit credentials, the SDK binds matching default secrets from your
account when the deployment supports automatic binding.
@y
If you omit credentials, the SDK binds matching default secrets from your
account when the deployment supports automatic binding.
@z

@x
{{< tabs group="sandboxes-sdk" persist=true >}}
{{< tab name="Go" >}}
@y
{{< tabs group="sandboxes-sdk" persist=true >}}
{{< tab name="Go" >}}
@z

@x
Pass `sandbox.WithoutSpecAutomaticBinding()` to skip automatic binding.
For an inline token, use `WithSpecInlineSecret` and `InlineToken`.
@y
Pass `sandbox.WithoutSpecAutomaticBinding()` to skip automatic binding.
For an inline token, use `WithSpecInlineSecret` and `InlineToken`.
@z

@x
{{< /tab >}}
{{< tab name="TypeScript" >}}
@y
{{< /tab >}}
{{< tab name="TypeScript" >}}
@z

@x
Set `automaticBinding: false` to skip automatic binding. For an inline
token, import `inlineToken` from `@docker/sandbox-sdk` and pass
`credentials: [{ service: "github", secret: inlineToken(token) }]`.
@y
Set `automaticBinding: false` to skip automatic binding. For an inline
token, import `inlineToken` from `@docker/sandbox-sdk` and pass
`credentials: [{ service: "github", secret: inlineToken(token) }]`.
@z

@x
{{< /tab >}}
{{< /tabs >}}
@y
{{< /tab >}}
{{< /tabs >}}
@z

@x
[Check deployment support](operations.md#check-what-your-deployment-serves)
before using inline secrets.
@y
[Check deployment support](operations.md#check-what-your-deployment-serves)
before using inline secrets.
@z

@x
Binding even one stored or inline secret disables automatic binding for the
entire sandbox. In the example above, the SDK binds the GitHub token only.
If another service needs a credential, bind it explicitly too.
@y
Binding even one stored or inline secret disables automatic binding for the
entire sandbox. In the example above, the SDK binds the GitHub token only.
If another service needs a credential, bind it explicitly too.
@z

@x
## Approve the domains a secret can reach
@y
## Approve the domains a secret can reach
@z

@x
Before you manage approved domains, [check that your deployment serves](operations.md#check-what-your-deployment-serves)
both `secretapproveddomain.get` and `secretapproveddomain.replace`.
Support can differ between your local daemon and Cloud.
@y
Before you manage approved domains, [check that your deployment serves](operations.md#check-what-your-deployment-serves)
both `secretapproveddomain.get` and `secretapproveddomain.replace`.
Support can differ between your local daemon and Cloud.
@z

@x
A kit declares where it sends a bound credential. The runtime checks those
domains when you create the sandbox. If a domain needs approval, Go returns
an error that matches `sandbox.ErrBindingApprovalRequired`. In TypeScript,
check `SandboxApiError.reason` for `BINDING_APPROVAL_REQUIRED`. The error
names the kit, the service, and the domains to review.
@y
A kit declares where it sends a bound credential. The runtime checks those
domains when you create the sandbox. If a domain needs approval, Go returns
an error that matches `sandbox.ErrBindingApprovalRequired`. In TypeScript,
check `SandboxApiError.reason` for `BINDING_APPROVAL_REQUIRED`. The error
names the kit, the service, and the domains to review.
@z

@x
Review the domains before approving them. For example, if your kit sends a
token to `ghe.example.com`, add that domain to the secret and retry the create
request.
@y
Review the domains before approving them. For example, if your kit sends a
token to `ghe.example.com`, add that domain to the secret and retry the create
request.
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
approved, err := client.Secrets.ApproveDomains(ctx, secret.ID(), "ghe.example.com")
if err != nil {
    return err
}
fmt.Println(approved.Domains)
```
@y
```go
approved, err := client.Secrets.ApproveDomains(ctx, secret.ID(), "ghe.example.com")
if err != nil {
    return err
}
fmt.Println(approved.Domains)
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
const approved = await client.secrets.approveDomains(secret.id, [
  "ghe.example.com",
]);
console.log(approved.domains);
```
@y
```typescript
const approved = await client.secrets.approveDomains(secret.id, [
  "ghe.example.com",
]);
console.log(approved.domains);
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
Use the exact lowercase domain or pattern the kit declares.
@y
Use the exact lowercase domain or pattern the kit declares.
@z

@x
{{< tabs group="sandboxes-sdk" persist=true >}}
{{< tab name="Go" >}}
@y
{{< tabs group="sandboxes-sdk" persist=true >}}
{{< tab name="Go" >}}
@z

@x
Read the list with `client.Secrets.ApprovedDomains`. To remove an entry,
pass the remaining entries to `client.Secrets.ReplaceApprovedDomains`.
@y
Read the list with `client.Secrets.ApprovedDomains`. To remove an entry,
pass the remaining entries to `client.Secrets.ReplaceApprovedDomains`.
@z

@x
{{< /tab >}}
{{< tab name="TypeScript" >}}
@y
{{< /tab >}}
{{< tab name="TypeScript" >}}
@z

@x
Read the list with `await client.secrets.approvedDomains(secret.id)`.
To remove an entry, pass the remaining entries to
`await client.secrets.replaceApprovedDomains(secret.id, domains)`.
@y
Read the list with `await client.secrets.approvedDomains(secret.id)`.
To remove an entry, pass the remaining entries to
`await client.secrets.replaceApprovedDomains(secret.id, domains)`.
@z

@x
{{< /tab >}}
{{< /tabs >}}
@y
{{< /tab >}}
{{< /tabs >}}
@z

@x
Over HTTP, use
[Get approved domains](/reference/api/sandboxes/latest/operations/getSecretApprovedDomains/)
or [Replace approved domains](/reference/api/sandboxes/latest/operations/replaceSecretApprovedDomains/).
@y
Over HTTP, use
[Get approved domains](__SUBDIR__/reference/api/sandboxes/latest/operations/getSecretApprovedDomains/)
or [Replace approved domains](__SUBDIR__/reference/api/sandboxes/latest/operations/replaceSecretApprovedDomains/).
@z

@x
## Rotate or remove the credential
@y
## Rotate or remove the credential
@z

@x
Use the secret ID to read its metadata. You can't retrieve the token.
@y
Use the secret ID to read its metadata. You can't retrieve the token.
@z

@x
Only Cloud sandboxes support rotating a stored secret in place. To rotate
the GitHub token, set `GH_TOKEN` to the new value and use your
[Cloud client](../authentication.md#sdk) to get the secret handle.
Rotating the token keeps the secret's ID and name.
@y
Only Cloud sandboxes support rotating a stored secret in place. To rotate
the GitHub token, set `GH_TOKEN` to the new value and use your
[Cloud client](../authentication.md#sdk) to get the secret handle.
Rotating the token keeps the secret's ID and name.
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
secret, err := client.Secrets.Get(ctx, id)
if err != nil {
    return err
}
token := os.Getenv("GH_TOKEN")
if token == "" {
    return errors.New("set GH_TOKEN before rotating the secret")
}
return secret.Replace(ctx, sandbox.TokenMaterial("github", token))
```
@y
```go
secret, err := client.Secrets.Get(ctx, id)
if err != nil {
    return err
}
token := os.Getenv("GH_TOKEN")
if token == "" {
    return errors.New("set GH_TOKEN before rotating the secret")
}
return secret.Replace(ctx, sandbox.TokenMaterial("github", token))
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
import { tokenMaterial } from "@docker/sandbox-sdk";
@y
```typescript
import { tokenMaterial } from "@docker/sandbox-sdk";
@z

@x
const token = process.env.GH_TOKEN;
@y
const token = process.env.GH_TOKEN;
@z

@x
if (!token) {
  throw new Error("Set GH_TOKEN");
}
@y
if (!token) {
  throw new Error("Set GH_TOKEN");
}
@z

@x
const secret = await client.secrets.get(secretId);
await secret.replace(tokenMaterial("github", token));
```
@y
const secret = await client.secrets.get(secretId);
await secret.replace(tokenMaterial("github", token));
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
When no workloads need the secret, call `secret.Delete(ctx)` in Go or
`await secret.delete()` in TypeScript if your
[deployment supports deletion](../cloud-vs-local.md#check-your-target).
@y
When no workloads need the secret, call `secret.Delete(ctx)` in Go or
`await secret.delete()` in TypeScript if your
[deployment supports deletion](../cloud-vs-local.md#check-your-target).
@z
