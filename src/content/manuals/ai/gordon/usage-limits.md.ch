%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Gordon usage limits
linkTitle: Usage limits
description: How Gordon usage quotas and reset windows work in Docker Desktop and the CLI
@y
title: Gordon usage limits
linkTitle: Usage limits
description: How Gordon usage quotas and reset windows work in Docker Desktop and the CLI
@z

@x
keywords: [gordon, usage, limits, quota, reset windows]
@y
keywords: [gordon, usage, limits, quota, reset windows]
@z

@x
{{< summary-bar feature_name="Gordon" >}}
@y
{{< summary-bar feature_name="Gordon" >}}
@z

@x
Gordon is free to use and comes with a usage limit. In Docker Desktop and the
CLI, usage counts toward your Docker account's limit.
@y
Gordon is free to use and comes with a usage limit. In Docker Desktop and the
CLI, usage counts toward your Docker account's limit.
@z

@x
## Usage limits
@y
## Usage limits
@z

@x
Existing paid subscribers keep their plan limits until May 31, 2027. After
that date, the standard limits described here apply. See the
[Gordon plan changes FAQs](./faq.md) for details.
@y
Existing paid subscribers keep their plan limits until May 31, 2027. After
that date, the standard limits described here apply. See the
[Gordon plan changes FAQs](./faq.md) for details.
@z

@x
The number of questions you can ask depends on their complexity. Questions
that involve more context, files, or Docker operations use more of your limit. Standard usage limit rates are measured in questions:
@y
The number of questions you can ask depends on their complexity. Questions
that involve more context, files, or Docker operations use more of your limit. Standard usage limit rates are measured in questions:
@z

@x
| Usage limit | Per 4 hours | Per day | Per month |
| ----------- | ----------- | ------- | --------- |
| Base        | ~40         | ~100    | ~180      |
@y
| Usage limit | Per 4 hours | Per day | Per month |
| ----------- | ----------- | ------- | --------- |
| Base        | ~40         | ~100    | ~180      |
@z

@x
## Reset windows
@y
## Reset windows
@z

@x
Usage limits apply across 4-hour, daily, and monthly windows. These windows
reset at fixed UTC times:
@y
Usage limits apply across 4-hour, daily, and monthly windows. These windows
reset at fixed UTC times:
@z

@x
- Every four hours, starting at 00:00 UTC
- Daily at 00:00 UTC
- Monthly on the first day of each calendar month at 00:00 UTC
@y
- Every four hours, starting at 00:00 UTC
- Daily at 00:00 UTC
- Monthly on the first day of each calendar month at 00:00 UTC
@z

@x
If you reach a usage limit, wait for the applicable window to reset before
using Gordon again.
@y
If you reach a usage limit, wait for the applicable window to reset before
using Gordon again.
@z

@x
## View your usage
@y
## View your usage
@z

@x
Docker Desktop shows a usage indicator so you can see how close you are to
your limit.
@y
Docker Desktop shows a usage indicator so you can see how close you are to
your limit.
@z

@x
## Fair use
@y
## Fair use
@z

@x
Gordon is free to use, and usage limits apply to every account. To keep Gordon available and responsive for everyone, Docker may throttle or restrict access for excessive or abusive usage, including:
@y
Gordon is free to use, and usage limits apply to every account. To keep Gordon available and responsive for everyone, Docker may throttle or restrict access for excessive or abusive usage, including:
@z

@x
- Usage that consumes a disproportionate share of capacity
- Usage intended to get around the limits
- Automated or programmatic use of Gordon outside of Docker Desktop and the `docker ai` CLI
@y
- Usage that consumes a disproportionate share of capacity
- Usage intended to get around the limits
- Automated or programmatic use of Gordon outside of Docker Desktop and the `docker ai` CLI
@z

@x
Docker reserves the right to restrict or suspend access for accounts that exceed fair use.
@y
Docker reserves the right to restrict or suspend access for accounts that exceed fair use.
@z

@x
### Abuse rate limit
@y
### Abuse rate limit
@z

@x
To protect the service and its infrastructure, Gordon also has an abuse rate limit. This limit:
@y
To protect the service and its infrastructure, Gordon also has an abuse rate limit. This limit:
@z

@x
- Applies per account, and equally to all accounts
- Is separate from the usage limits described earlier
- Changes over time depending on load and other factors
- Is designed to be reached only by unusual spikes in activity, not by typical use
@y
- Applies per account, and equally to all accounts
- Is separate from the usage limits described earlier
- Changes over time depending on load and other factors
- Is designed to be reached only by unusual spikes in activity, not by typical use
@z

@x
You can tell the abuse rate limit apart from a usage limit by the message you see. When you reach a usage limit, Gordon tells you when the applicable window resets. When you reach the abuse rate limit, Gordon returns a `429 Too Many Requests` response URL. 
@y
You can tell the abuse rate limit apart from a usage limit by the message you see. When you reach a usage limit, Gordon tells you when the applicable window resets. When you reach the abuse rate limit, Gordon returns a `429 Too Many Requests` response URL. 
@z
