%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Manage cloud network policy
linkTitle: Network policy
description: Control outbound connections from Docker cloud sandboxes with personal account and sandbox-level network rules.
keywords: docker sandboxes, cloud network policy, sbx cloud, allow network, deny network
@y
title: Manage cloud network policy
linkTitle: Network policy
description: Control outbound connections from Docker cloud sandboxes with personal account and sandbox-level network rules.
keywords: docker sandboxes, cloud network policy, sbx cloud, allow network, deny network
@z

@x
Cloud network policy controls outbound connections from cloud sandboxes. Use
`sbx --cloud policy` to manage personal account rules, edit the rules you set for
an individual sandbox, and check which rules the sandbox enforces.
@y
Cloud network policy controls outbound connections from cloud sandboxes. Use
`sbx --cloud policy` to manage personal account rules, edit the rules you set for
an individual sandbox, and check which rules the sandbox enforces.
@z

@x
> [!IMPORTANT]
>
> After you move a sandbox to the cloud, the cloud account's network policy
> applies. Set any sandbox-specific rules you need for the cloud, then verify
> access with connection checks and policy logs.
@y
> [!IMPORTANT]
>
> After you move a sandbox to the cloud, the cloud account's network policy
> applies. Set any sandbox-specific rules you need for the cloud, then verify
> access with connection checks and policy logs.
@z

@x
See [Outbound network access](/manuals/sandboxes/network-access.md) for how kit and policy rules work together.
@y
See [Outbound network access](/manuals/sandboxes/network-access.md) for how kit and policy rules work together.
@z

@x
## Understand policy scope
@y
## Understand policy scope
@z

@x
- In a personal account, account-level `sbx --cloud policy` edits manage your
  cloud network policy in Docker governance. You can also use Docker Home if
  your account has access to the policy editor. Configure
  [local sandbox rules](/manuals/ai-governance/local/_index.md) separately.
- For an individual sandbox, you can [set rules at creation](#create-a-sandbox-with-network-rules)
  and [edit those rules](#edit-a-sandboxs-network-rules). Agents and kits can
  also supply rules. Matching deny rules take precedence over allow rules
  across applicable policies.
@y
- In a personal account, account-level `sbx --cloud policy` edits manage your
  cloud network policy in Docker governance. You can also use Docker Home if
  your account has access to the policy editor. Configure
  [local sandbox rules](/manuals/ai-governance/local/_index.md) separately.
- For an individual sandbox, you can [set rules at creation](#create-a-sandbox-with-network-rules)
  and [edit those rules](#edit-a-sandboxs-network-rules). Agents and kits can
  also supply rules. Matching deny rules take precedence over allow rules
  across applicable policies.
@z

@x
For cloud network policy managed by Docker Governance, use destination
patterns such as hostnames and ports in the CLI.
@y
For cloud network policy managed by Docker Governance, use destination
patterns such as hostnames and ports in the CLI.
@z

@x
For accounts that still use legacy cloud network policy, see
[Resolve migration problems](#resolve-migration-problems).
@y
For accounts that still use legacy cloud network policy, see
[Resolve migration problems](#resolve-migration-problems).
@z

@x
## Initialize account policy
@y
## Initialize account policy
@z

@x
Set the personal account policy to `allow-all`, `balanced`, or `deny-all`.
@y
Set the personal account policy to `allow-all`, `balanced`, or `deny-all`.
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
The default applies to cloud sandboxes that use your personal account policy.
Setting `deny-all` with an empty allow and deny list writes an explicit deny
of every destination.
@y
The default applies to cloud sandboxes that use your personal account policy.
Setting `deny-all` with an empty allow and deny list writes an explicit deny
of every destination.
@z

@x
The `balanced` preset sets `deny-all` as the default and adds allow rules for
common development services.
@y
The `balanced` preset sets `deny-all` as the default and adds allow rules for
common development services.
@z

@x
You can run `init` again to change the default. Existing allow and deny rules
remain in place. Use `reset` first only if you intend to replace those rules.
@y
You can run `init` again to change the default. Existing allow and deny rules
remain in place. Use `reset` first only if you intend to replace those rules.
@z

@x
## Add network rules
@y
## Add network rules
@z

@x
Add an exception to your personal account policy.
@y
Add an exception to your personal account policy.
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
### Create a sandbox with network rules
@y
### Create a sandbox with network rules
@z

@x
If Docker Governance manages your cloud network policy, use `--allow-network`
or `--deny-network` when you create a sandbox to set rules you can edit later
from the CLI. This example allows GitHub API access and denies `example.com`.
@y
If Docker Governance manages your cloud network policy, use `--allow-network`
or `--deny-network` when you create a sandbox to set rules you can edit later
from the CLI. This example allows GitHub API access and denies `example.com`.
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
If `sbx` warns that it couldn't make the rules editable, the rules still apply.
Follow the Docker Home link in the warning to check your editing options.
@y
If `sbx` warns that it couldn't make the rules editable, the rules still apply.
Follow the Docker Home link in the warning to check your editing options.
@z

@x
### Edit a sandbox's network rules
@y
### Edit a sandbox's network rules
@z

@x
To edit rules you set when creating the sandbox, pass its name or ID with
`--sandbox`. Use `allow` to permit a destination and `deny` to block it. Use
`rm --resource` to remove a pattern from the sandbox's allow and deny lists.
After removal, access depends on the other applicable rules and the default
policy.
@y
To edit rules you set when creating the sandbox, pass its name or ID with
`--sandbox`. Use `allow` to permit a destination and `deny` to block it. Use
`rm --resource` to remove a pattern from the sandbox's allow and deny lists.
After removal, access depends on the other applicable rules and the default
policy.
@z

@x
```console
$ sbx --cloud policy allow network --sandbox cloud-project registry.npmjs.org:443
$ sbx --cloud policy deny network --sandbox cloud-project example.org
$ sbx --cloud policy rm network --sandbox cloud-project --resource example.com
```
@y
```console
$ sbx --cloud policy allow network --sandbox cloud-project registry.npmjs.org:443
$ sbx --cloud policy deny network --sandbox cloud-project example.org
$ sbx --cloud policy rm network --sandbox cloud-project --resource example.com
```
@z

@x
Keep at least one rule in the policy. To replace the last rule, add its
replacement first. Use presets and resets for personal account policy.
@y
Keep at least one rule in the policy. To replace the last rule, add its
replacement first. Use presets and resets for personal account policy.
@z

@x
If the sandbox has no rules you can edit from the CLI, create another sandbox
with `--allow-network` or `--deny-network`.
@y
If the sandbox has no rules you can edit from the CLI, create another sandbox
with `--allow-network` or `--deny-network`.
@z

@x
A running sandbox picks up edits within a few minutes. Start a stopped sandbox
before checking its policy.
@y
A running sandbox picks up edits within a few minutes. Start a stopped sandbox
before checking its policy.
@z

@x
## Inspect network policy
@y
## Inspect network policy
@z

@x
Run `policy ls` to see the account policy. Pass a running sandbox's name or ID
as an argument to see the policy it enforces, including rules from all
applicable policies.
@y
Run `policy ls` to see the account policy. Pass a running sandbox's name or ID
as an argument to see the policy it enforces, including rules from all
applicable policies.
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
To verify that the changes have taken effect, test a destination you expect
to reach and one you expect to be blocked. Then review the connection decisions.
@y
To verify that the changes have taken effect, test a destination you expect
to reach and one you expect to be blocked. Then review the connection decisions.
@z

@x
```console
$ sbx --cloud exec cloud-project curl -I --max-time 10 https://registry.npmjs.org
$ sbx --cloud exec cloud-project curl -I --max-time 10 https://example.org
$ sbx --cloud policy log cloud-project
```
@y
```console
$ sbx --cloud exec cloud-project curl -I --max-time 10 https://registry.npmjs.org
$ sbx --cloud exec cloud-project curl -I --max-time 10 https://example.org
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
Remove a personal account rule by its pattern, from whichever allow or deny
list contains it.
@y
Remove a personal account rule by its pattern, from whichever allow or deny
list contains it.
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
Use `policy reset` to reset your personal account policy.
@y
Use `policy reset` to reset your personal account policy.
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
Reset replaces only your personal account network rules with an allow for every
host. The command asks for confirmation and prints the default stored by the
server after the reset. Use `--force` in scripts. The command doesn't restart
the local daemon.
@y
Reset replaces only your personal account network rules with an allow for every
host. The command asks for confirmation and prints the default stored by the
server after the reset. Use `--force` in scripts. The command doesn't restart
the local daemon.
@z

@x
Running cloud sandboxes that use your personal account policy pick up
account-level changes within a few minutes.
@y
Running cloud sandboxes that use your personal account policy pick up
account-level changes within a few minutes.
@z

@x
## Resolve migration problems
@y
## Resolve migration problems
@z

@x
Cloud commands automatically migrate eligible personal accounts from legacy
cloud network policy to Docker governance. If a command reports that migration
is blocked, follow its warning to resolve the conflict, then run the command
again. For example, conflicting Docker governance rules or existing sandboxes
that still rely on the legacy policy can block migration. Manage Docker
governance rules in [Docker Home](https://app.docker.com).
@y
Cloud commands automatically migrate eligible personal accounts from legacy
cloud network policy to Docker governance. If a command reports that migration
is blocked, follow its warning to resolve the conflict, then run the command
again. For example, conflicting Docker governance rules or existing sandboxes
that still rely on the legacy policy can block migration. Manage Docker
governance rules in [Docker Home](https://app.docker.com).
@z

@x
Until migration completes, cloud policy commands for the personal account use
the legacy policy store. In that store, `policy reset` removes the custom
account policy and returns to the platform default.
@y
Until migration completes, cloud policy commands for the personal account use
the legacy policy store. In that store, `policy reset` removes the custom
account policy and returns to the platform default.
@z
