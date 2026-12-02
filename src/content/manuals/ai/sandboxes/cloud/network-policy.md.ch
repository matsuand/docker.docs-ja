%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Manage cloud network policy
linkTitle: Network policy
description: Control outbound connections from Docker cloud sandboxes with account-level and sandbox-level allow and deny network rules.
keywords: docker sandboxes, cloud network policy, sbx cloud, allow network, deny network
@y
title: Manage cloud network policy
linkTitle: Network policy
description: Control outbound connections from Docker cloud sandboxes with account-level and sandbox-level allow and deny network rules.
keywords: docker sandboxes, cloud network policy, sbx cloud, allow network, deny network
@z

@x
Cloud network policy controls outbound connections from cloud sandboxes. Use
`sbx --cloud policy` to manage account rules and inspect sandbox network access.
@y
Cloud network policy controls outbound connections from cloud sandboxes. Use
`sbx --cloud policy` to manage account rules and inspect sandbox network access.
@z

@x
> [!IMPORTANT]
>
> Rules configured for an individual local sandbox aren't copied to cloud
> sandboxes. Set cloud sandbox rules at creation and verify network access
> using connection checks and policy logs.
@y
> [!IMPORTANT]
>
> Rules configured for an individual local sandbox aren't copied to cloud
> sandboxes. Set cloud sandbox rules at creation and verify network access
> using connection checks and policy logs.
@z

@x
## Understand policy scope
@y
## Understand policy scope
@z

@x
Your Docker governance policy supplies the account-level network rules for
cloud sandboxes. Account-level `sbx --cloud policy` commands edit the signed-in
user's Docker governance policy, which also applies to local sandboxes. You can
also manage this policy at https://app.docker.com. Organization account policy
cannot be edited with `sbx`.
@y
Your Docker governance policy supplies the account-level network rules for
cloud sandboxes. Account-level `sbx --cloud policy` commands edit the signed-in
user's Docker governance policy, which also applies to local sandboxes. You can
also manage this policy at https://app.docker.com. Organization account policy
cannot be edited with `sbx`.
@z

@x
Set sandbox-specific rules at creation with `--allow-network` and
`--deny-network`. The CLI rejects later edits with `--sandbox`. Agents and kits
can also declare the network access they need. Matching deny rules take
precedence over allow rules across the applicable policies.
@y
Set sandbox-specific rules at creation with `--allow-network` and
`--deny-network`. The CLI rejects later edits with `--sandbox`. Agents and kits
can also declare the network access they need. Matching deny rules take
precedence over allow rules across the applicable policies.
@z

@x
Cloud commands automatically migrate legacy cloud network policy to Docker
governance. If the CLI reports a problem, see
[Resolve migration problems](#resolve-migration-problems).
@y
Cloud commands automatically migrate legacy cloud network policy to Docker
governance. If the CLI reports a problem, see
[Resolve migration problems](#resolve-migration-problems).
@z

@x
Define the intended policy for your cloud sandboxes. After creation, inspect the
configured rules and [verify connection decisions](#inspect-network-policy).
@y
Define the intended policy for your cloud sandboxes. After creation, inspect the
configured rules and [verify connection decisions](#inspect-network-policy).
@z

@x
## Initialize account policy
@y
## Initialize account policy
@z

@x
Set the account policy to `allow-all`, `balanced`, or `deny-all`:
@y
Set the account policy to `allow-all`, `balanced`, or `deny-all`:
@z

@x
```console
$ sbx --cloud policy init deny-all
```
@y
```console
$ sbx --cloud policy init deny-all
```
@z

@x
The default applies to your cloud sandboxes in the Docker account. You can add
rules after initialization or specify initial rules when creating a sandbox.
Setting deny-all with no allow or deny rules writes an explicit deny of every
destination.
@y
The default applies to your cloud sandboxes in the Docker account. You can add
rules after initialization or specify initial rules when creating a sandbox.
Setting deny-all with no allow or deny rules writes an explicit deny of every
destination.
@z

@x
The `balanced` preset sets deny-all as the default and adds allow rules for
common development services.
@y
The `balanced` preset sets deny-all as the default and adds allow rules for
common development services.
@z

@x
You can run `init` again to change the default. Existing allow and deny rules
remain in place. Use `reset` before choosing another preset.
@y
You can run `init` again to change the default. Existing allow and deny rules
remain in place. Use `reset` before choosing another preset.
@z

@x
## Add network rules
@y
## Add network rules
@z

@x
Add an account-level exception:
@y
Add an account-level exception:
@z

@x
```console
$ sbx --cloud policy allow network api.github.com:443
```
@y
```console
$ sbx --cloud policy allow network api.github.com:443
```
@z

@x
Deny rules take precedence when the same destination matches both an allow
rule and a deny rule.
@y
Deny rules take precedence when the same destination matches both an allow
rule and a deny rule.
@z

@x
Cloud rules match network destinations. HTTP method and path restrictions,
`--protocol`, and local governance profiles aren't supported.
@y
Cloud rules match network destinations. HTTP method and path restrictions,
`--protocol`, and local governance profiles aren't supported.
@z

@x
You can also add initial rules while creating a sandbox:
@y
You can also add initial rules while creating a sandbox:
@z

@x
```console
$ sbx --cloud create --name cloud-project \
    --allow-network api.github.com:443 \
    --deny-network example.com claude
```
@y
```console
$ sbx --cloud create --name cloud-project \
    --allow-network api.github.com:443 \
    --deny-network example.com claude
```
@z

@x
## Inspect network policy
@y
## Inspect network policy
@z

@x
Inspect your account policy or a sandbox's configured policy:
@y
Inspect your account policy or a sandbox's configured policy:
@z

@x
```console
$ sbx --cloud policy ls
$ sbx --cloud policy ls cloud-project
```
@y
```console
$ sbx --cloud policy ls
$ sbx --cloud policy ls cloud-project
```
@z

@x
These commands show the policy in effect. The sandbox view requires a running
sandbox.
@y
These commands show the policy in effect. The sandbox view requires a running
sandbox.
@z

@x
To verify enforcement, attempt the connection from the sandbox, then review
the connection decisions:
@y
To verify enforcement, attempt the connection from the sandbox, then review
the connection decisions:
@z

@x
```console
$ sbx --cloud exec cloud-project curl -I https://api.github.com
$ sbx --cloud policy log cloud-project
```
@y
```console
$ sbx --cloud exec cloud-project curl -I https://api.github.com
$ sbx --cloud policy log cloud-project
```
@z

@x
These records describe cloud network policy decisions. They aren't Docker AI
Governance organization audit logs.
@y
These records describe cloud network policy decisions. They aren't Docker AI
Governance organization audit logs.
@z

@x
## Remove network rules
@y
## Remove network rules
@z

@x
Remove an account rule by its pattern, from whichever allow or deny list
contains it:
@y
Remove an account rule by its pattern, from whichever allow or deny list
contains it:
@z

@x
```console
$ sbx --cloud policy rm network --resource api.github.com:443
```
@y
```console
$ sbx --cloud policy rm network --resource api.github.com:443
```
@z

@x
Reset the account policy:
@y
Reset the account policy:
@z

@x
```console
$ sbx --cloud policy reset
```
@y
```console
$ sbx --cloud policy reset
```
@z

@x
Reset replaces your Docker governance network rules with an allow for every
host. Sandbox-specific policies remain in place.
@y
Reset replaces your Docker governance network rules with an allow for every
host. Sandbox-specific policies remain in place.
@z

@x
The command asks for confirmation and prints the default stored by the server
after the reset. Use `--force` in scripts. The command doesn't restart the
local daemon.
@y
The command asks for confirmation and prints the default stored by the server
after the reset. Use `--force` in scripts. The command doesn't restart the
local daemon.
@z

@x
## Resolve migration problems
@y
## Resolve migration problems
@z

@x
If a policy command reports that migration is blocked, follow its warning to
resolve the conflict, then run the command again. For example, migration can
be blocked by conflicting Docker governance rules or existing sandboxes that
still rely on the legacy policy. Manage Docker governance rules at
https://app.docker.com.
@y
If a policy command reports that migration is blocked, follow its warning to
resolve the conflict, then run the command again. For example, migration can
be blocked by conflicting Docker governance rules or existing sandboxes that
still rely on the legacy policy. Manage Docker governance rules at
https://app.docker.com.
@z

@x
Until migration completes, cloud policy commands use the legacy policy store.
In that store, `policy reset` removes the custom account policy and returns to
the platform default.
@y
Until migration completes, cloud policy commands use the legacy policy store.
In that store, `policy reset` removes the custom account policy and returns to
the platform default.
@z
