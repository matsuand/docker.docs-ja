%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Account FAQs
linkTitle: Accounts
@y
title: Account FAQs
linkTitle: Accounts
@z

@x
description: >-
  FAQs about Docker IDs, account creation, organizations, companies, seats,
  members, and Insights
keywords:
  - docker ID
  - docker account FAQ
  - change docker ID
  - username taken
  - trademark
  - organization name
  - organization namespace
  - create account
  - Google
  - GitHub
  - deactivate docker ID
  - organizations
  - members
  - seats
  - company
  - company owners
  - convert Docker account
  - sign in after convert
  - organization owner
  - Insights
  - Desktop insights
  - analyticsEnabled
  - personal access token
  - auto-generated token
  - incorrect authentication credentials
tags: [FAQ]
@y
description: >-
  FAQs about Docker IDs, account creation, organizations, companies, seats,
  members, and Insights
keywords:
  - docker ID
  - docker account FAQ
  - change docker ID
  - username taken
  - trademark
  - organization name
  - organization namespace
  - create account
  - Google
  - GitHub
  - deactivate docker ID
  - organizations
  - members
  - seats
  - company
  - company owners
  - convert Docker account
  - sign in after convert
  - organization owner
  - Insights
  - Desktop insights
  - analyticsEnabled
  - personal access token
  - auto-generated token
  - incorrect authentication credentials
tags: [FAQ]
@z

@x
## Individual accounts
@y
## Individual accounts
@z

@x
{{% question title="What is a Docker ID?" level="3" %}}
@y
{{% question title="What is a Docker ID?" level="3" %}}
@z

@x
A Docker ID is a username for your Docker account that lets you access Docker
products. To create a Docker ID you need one of the following:
@y
A Docker ID is a username for your Docker account that lets you access Docker
products. To create a Docker ID you need one of the following:
@z

@x
- An email address
- A Google account
- A GitHub account
@y
- An email address
- A Google account
- A GitHub account
@z

@x
Your Docker ID must be between 4 and 30 characters long, and can only contain
numbers and lowercase letters. You can't use any special characters or spaces.
@y
Your Docker ID must be between 4 and 30 characters long, and can only contain
numbers and lowercase letters. You can't use any special characters or spaces.
@z

@x
For more information, see
[Create a Docker account](/manuals/accounts/individual/create-account.md).
@y
For more information, see
[Create a Docker account](/manuals/accounts/individual/create-account.md).
@z

@x
{{% /question %}}
@y
{{% /question %}}
@z

@x
{{% question title="Can I change my Docker ID?" level="3" %}}
@y
{{% question title="Can I change my Docker ID?" level="3" %}}
@z

@x
No. You can't change your Docker ID once it's created. If you need a different
Docker ID, you must create a new Docker account with a new Docker ID.
@y
No. You can't change your Docker ID once it's created. If you need a different
Docker ID, you must create a new Docker account with a new Docker ID.
@z

@x
Docker IDs can't be reused after deactivation.
@y
Docker IDs can't be reused after deactivation.
@z

@x
{{% /question %}}
@y
{{% /question %}}
@z

@x
{{% question title="What if my Docker ID is taken?" level="3" %}}
@y
{{% question title="What if my Docker ID is taken?" level="3" %}}
@z

@x
All Docker IDs are first-come, first-served except for companies that have a
U.S. Trademark on a username.
@y
All Docker IDs are first-come, first-served except for companies that have a
U.S. Trademark on a username.
@z

@x
If you have a trademark for your Docker ID,
[Docker Support](https://app.docker.com/support/contact/) can retrieve the
Docker ID for you.
@y
If you have a trademark for your Docker ID,
[Docker Support](https://app.docker.com/support/contact/) can retrieve the
Docker ID for you.
@z

@x
{{% /question %}}
@y
{{% /question %}}
@z

@x
{{% question title="Why did one of my personal access tokens disappear?" level="3" %}}
@y
{{% question title="Why did one of my personal access tokens disappear?" level="3" %}}
@z

@x
Signing in to Docker Desktop creates an auto-generated personal access
token for CLI authentication. An account can have five of these tokens.
When Docker Desktop creates another one, it deletes the least recently
used auto-generated token. A token that has never been used is ranked
by when it was created. The deleted token is removed from your token
list.
@y
Signing in to Docker Desktop creates an auto-generated personal access
token for CLI authentication. An account can have five of these tokens.
When Docker Desktop creates another one, it deletes the least recently
used auto-generated token. A token that has never been used is ranked
by when it was created. The deleted token is removed from your token
list.
@z

@x
Tokens you create yourself are not deleted this way. They stay in the
list until you delete them. A revoked token stays in the list with a
status of **Revoked**.
@y
Tokens you create yourself are not deleted this way. They stay in the
list until you delete them. A revoked token stays in the list with a
status of **Revoked**.
@z

@x
For how these tokens are created and how to tell them apart, see
[Auto-generated PATs](/manuals/security/access-tokens/personal-access-tokens.md#auto-generated-tokens).
@y
For how these tokens are created and how to tell them apart, see
[Auto-generated PATs](/manuals/security/access-tokens/personal-access-tokens.md#auto-generated-tokens).
@z

@x
{{% /question %}}
@y
{{% /question %}}
@z

@x
{{% question title="Why does sign-in fail with \"Incorrect authentication credentials\"?" level="3" %}}
@y
{{% question title="Why does sign-in fail with \"Incorrect authentication credentials\"?" level="3" %}}
@z

@x
`docker login` returns `Incorrect authentication credentials` when the
username and secret don't match a credential that can sign in. The
message is the same when a personal access token is wrong, expired,
inactive, or revoked, and when the username is not the account that
owns the token.
@y
`docker login` returns `Incorrect authentication credentials` when the
username and secret don't match a credential that can sign in. The
message is the same when a personal access token is wrong, expired,
inactive, or revoked, and when the username is not the account that
owns the token.
@z

@x
Check the following:
@y
Check the following:
@z

@x
1. The username is the Docker ID of the account that owns the token.
   Use an organization name only with an
   [organization access token](/manuals/security/access-tokens/organization-access-tokens.md).
1. You pasted the full token, with no spaces or line breaks. Docker
   shows a token only once. If you no longer have it,
   [create a new personal access token](/manuals/security/access-tokens/personal-access-tokens.md#create).
1. On the **Personal access tokens** page, find the token and use its
   status:
   - **Expired:** Create a new token. You can't change the expiration
     date.
   - **Inactive:** Select **Activate**.
   - **Revoked:** The token can't be used again. Delete it and create
     a new one.
@y
1. The username is the Docker ID of the account that owns the token.
   Use an organization name only with an
   [organization access token](/manuals/security/access-tokens/organization-access-tokens.md).
1. You pasted the full token, with no spaces or line breaks. Docker
   shows a token only once. If you no longer have it,
   [create a new personal access token](/manuals/security/access-tokens/personal-access-tokens.md#create).
1. On the **Personal access tokens** page, find the token and use its
   status:
   - **Expired:** Create a new token. You can't change the expiration
     date.
   - **Inactive:** Select **Activate**.
   - **Revoked:** The token can't be used again. Delete it and create
     a new one.
@z

@x
{{% /question %}}
@y
{{% /question %}}
@z

@x
## Organizations
@y
## Organizations
@z

@x
{{% question title="What's an organization name or namespace?" level="3" %}}
@y
{{% question title="What's an organization name or namespace?" level="3" %}}
@z

@x
The organization namespace and the organization name are different.
@y
The organization namespace and the organization name are different.
@z

@x
The namespace is the permanent identifier for the organization. Image names
use it as the first part, as in `namespace/image:tag`. You can't change it,
and it can't match an existing Docker ID.
@y
The namespace is the permanent identifier for the organization. Image names
use it as the first part, as in `namespace/image:tag`. You can't change it,
and it can't match an existing Docker ID.
@z

@x
The organization name is the public name of the organization. You can change
it.
@y
The organization name is the public name of the organization. You can change
it.
@z

@x
For the fields you set when you create an organization, see
[Create a Docker organization](/manuals/accounts/organization/setup/orgs.md).
@y
For the fields you set when you create an organization, see
[Create a Docker organization](/manuals/accounts/organization/setup/orgs.md).
@z

@x
{{% /question %}}
@y
{{% /question %}}
@z

@x
{{% question title="How can I see how many active users are in my organization?" level="3" %}}
@y
{{% question title="How can I see how many active users are in my organization?" level="3" %}}
@z

@x
If your organization uses a Software Asset Management tool, you can use it to
find out how many users have Docker Desktop installed. If your organization
doesn't use this software, you can run an internal survey
to find out who is using Docker Desktop.
@y
If your organization uses a Software Asset Management tool, you can use it to
find out how many users have Docker Desktop installed. If your organization
doesn't use this software, you can run an internal survey
to find out who is using Docker Desktop.
@z

@x
For more information, see
[Identify your Docker users and their Docker accounts](/manuals/accounts/organization/setup/onboard.md#step-one-identify-your-docker-users).
@y
For more information, see
[Identify your Docker users and their Docker accounts](/manuals/accounts/organization/setup/onboard.md#step-one-identify-your-docker-users).
@z

@x
{{% /question %}}
@y
{{% /question %}}
@z

@x
{{% question title="Do users need to authenticate with Docker before an owner can add them to an organization?" level="3" %}}
@y
{{% question title="Do users need to authenticate with Docker before an owner can add them to an organization?" level="3" %}}
@z

@x
No. Organization owners can invite users with their email addresses, and also
assign them to a team during the invite process.
@y
No. Organization owners can invite users with their email addresses, and also
assign them to a team during the invite process.
@z

@x
{{% /question %}}
@y
{{% /question %}}
@z

@x
{{% question title="Can I force my organization's members to authenticate before using Docker Desktop and are there any benefits?" level="3" %}}
@y
{{% question title="Can I force my organization's members to authenticate before using Docker Desktop and are there any benefits?" level="3" %}}
@z

@x
Yes. You can
[enforce sign-in](/manuals/desktop/enterprise/enforce-sign-in/_index.md).
When you configure enforcement, use your
[organization namespace](/manuals/accounts/organization/setup/_index.md#names-versus-namespaces),
not the organization display name. See
[Configure sign-in enforcement](/manuals/desktop/enterprise/enforce-sign-in/methods.md).
@y
Yes. You can
[enforce sign-in](/manuals/desktop/enterprise/enforce-sign-in/_index.md).
When you configure enforcement, use your
[organization namespace](/manuals/accounts/organization/setup/_index.md#names-versus-namespaces),
not the organization display name. See
[Configure sign-in enforcement](/manuals/desktop/enterprise/enforce-sign-in/methods.md).
@z

@x
Some benefits of enforcing sign-in are:
@y
Some benefits of enforcing sign-in are:
@z

@x
- Ensures users receive the benefits of your subscription.
- Ensures security features like
  [Image Access Management](/manuals/desktop/enterprise/hardened-desktop/image-access-management.md)
  and
  [Registry Access Management](/manuals/desktop/enterprise/hardened-desktop/registry-access-management.md)
  are applied.
- Ensures you gain insights into users' activity.
@y
- Ensures users receive the benefits of your subscription.
- Ensures security features like
  [Image Access Management](/manuals/desktop/enterprise/hardened-desktop/image-access-management.md)
  and
  [Registry Access Management](/manuals/desktop/enterprise/hardened-desktop/registry-access-management.md)
  are applied.
- Ensures you gain insights into users' activity.
@z

@x
{{% /question %}}
@y
{{% /question %}}
@z

@x
{{% question title="Can I convert my personal Docker ID to an organization account?" level="3" %}}
@y
{{% question title="Can I convert my personal Docker ID to an organization account?" level="3" %}}
@z

@x
Yes. You can convert your user account to an organization account. Once you
convert a user account into an organization, it's not possible to
revert it to a personal user account.
@y
Yes. You can convert your user account to an organization account. Once you
convert a user account into an organization, it's not possible to
revert it to a personal user account.
@z

@x
For prerequisites and instructions, see
[Convert an account into an organization](/manuals/accounts/organization/setup/convert-account.md).
@y
For prerequisites and instructions, see
[Convert an account into an organization](/manuals/accounts/organization/setup/convert-account.md).
@z

@x
{{% /question %}}
@y
{{% /question %}}
@z

@x
{{% question title="Can I convert an individual account that uses single sign-on?" level="3" %}}
@y
{{% question title="Can I convert an individual account that uses single sign-on?" level="3" %}}
@z

@x
No. **Convert** shows "Your account uses single sign-on. Contact your
administrator to manage these settings."
@y
No. **Convert** shows "Your account uses single sign-on. Contact your
administrator to manage these settings."
@z

@x
{{% /question %}}
@y
{{% /question %}}
@z

@x
{{% question title="Why can't I sign in after converting my account to an organization?" level="3" %}}
@y
{{% question title="Why can't I sign in after converting my account to an organization?" level="3" %}}
@z

@x
Converting signs you out and removes your email address from every Docker
account, so you can no longer sign in with it. Sign in with the Docker ID you
named as the owner and select the organization in Docker Home. If you named
someone else as the owner, sign up again and ask that owner to invite you. See
[Convert a Docker account to an organization](/manuals/accounts/organization/setup/convert-account.md#conversion)
for the full explanation.
@y
Converting signs you out and removes your email address from every Docker
account, so you can no longer sign in with it. Sign in with the Docker ID you
named as the owner and select the organization in Docker Home. If you named
someone else as the owner, sign up again and ask that owner to invite you. See
[Convert a Docker account to an organization](/manuals/accounts/organization/setup/convert-account.md#conversion)
for the full explanation.
@z

@x
{{% /question %}}
@y
{{% /question %}}
@z

@x
{{% question title="Do organization invitees take up seats?" level="3" %}}
@y
{{% question title="Do organization invitees take up seats?" level="3" %}}
@z

@x
Yes. A user invited to an organization will take up one of the provisioned
seats, even if that user hasn't accepted their invitation yet.
@y
Yes. A user invited to an organization will take up one of the provisioned
seats, even if that user hasn't accepted their invitation yet.
@z

@x
To manage invites, see [Manage organization members](/manuals/accounts/organization/manage/members.md).
@y
To manage invites, see [Manage organization members](/manuals/accounts/organization/manage/members.md).
@z

@x
{{% /question %}}
@y
{{% /question %}}
@z

@x
{{% question title="Do organization owners take a seat?" level="3" %}}
@y
{{% question title="Do organization owners take a seat?" level="3" %}}
@z

@x
Yes. Organization owners occupy a seat.
@y
Yes. Organization owners occupy a seat.
@z

@x
{{% /question %}}
@y
{{% /question %}}
@z

@x
{{% question title="What is the difference between user, invitee, seat, and member?" level="3" %}}
@y
{{% question title="What is the difference between user, invitee, seat, and member?" level="3" %}}
@z

@x
- User: Docker user with a Docker ID.
- Invitee: A user that an administrator has invited to join an organization but
  has not yet accepted their invitation.
- Seats: The number of purchased seats in an organization.
- Member: A user who has received and accepted an invitation to join an
  organization. Member can also refer to a member of a team within an
  organization.
@y
- User: Docker user with a Docker ID.
- Invitee: A user that an administrator has invited to join an organization but
  has not yet accepted their invitation.
- Seats: The number of purchased seats in an organization.
- Member: A user who has received and accepted an invitation to join an
  organization. Member can also refer to a member of a team within an
  organization.
@z

@x
{{% /question %}}
@y
{{% /question %}}
@z

@x
{{% question title="If I have two organizations and a user belongs to both organizations, do they take up two seats?" level="3" %}}
@y
{{% question title="If I have two organizations and a user belongs to both organizations, do they take up two seats?" level="3" %}}
@z

@x
Yes. In a scenario where a user belongs to two organizations, they take up one
seat in each organization.
@y
Yes. In a scenario where a user belongs to two organizations, they take up one
seat in each organization.
@z

@x
{{% /question %}}
@y
{{% /question %}}
@z

@x
{{% question title="Why is Insights data missing for some users?" level="3" %}}
@y
{{% question title="Why is Insights data missing for some users?" level="3" %}}
@z

@x
Older versions of Docker Desktop may omit some metrics. Update those users to
the latest Docker Desktop release.
@y
Older versions of Docker Desktop may omit some metrics. Update those users to
the latest Docker Desktop release.
@z

@x
For prerequisites and how to open Insights, see
[Insights](/manuals/accounts/organization/insights.md).
@y
For prerequisites and how to open Insights, see
[Insights](/manuals/accounts/organization/insights.md).
@z

@x
{{% /question %}}
@y
{{% /question %}}
@z

@x
{{% question title="Why are opted-out users missing from Insights?" level="3" %}}
@y
{{% question title="Why are opted-out users missing from Insights?" level="3" %}}
@z

@x
Insights includes a user only when **Send usage statistics**
(`analyticsEnabled`) is on. Turn the setting on for users who opted out. At
scale, use
[Settings
Management](/manuals/desktop/enterprise/hardened-desktop/settings-management/_index.md)
and set `analyticsEnabled` to `true`.
@y
Insights includes a user only when **Send usage statistics**
(`analyticsEnabled`) is on. Turn the setting on for users who opted out. At
scale, use
[Settings
Management](/manuals/desktop/enterprise/hardened-desktop/settings-management/_index.md)
and set `analyticsEnabled` to `true`.
@z

@x
{{% /question %}}
@y
{{% /question %}}
@z

@x
{{% question title="Why is Docker Engine usage missing from Insights?" level="3" %}}
@y
{{% question title="Why is Docker Engine usage missing from Insights?" level="3" %}}
@z

@x
Only Docker Desktop sends Insights data. A standalone Docker Engine install
sends none.
@y
Only Docker Desktop sends Insights data. A standalone Docker Engine install
sends none.
@z

@x
{{% /question %}}
@y
{{% /question %}}
@z

@x
{{% question title="Why are some users excluded from Insights?" level="3" %}}
@y
{{% question title="Why are some users excluded from Insights?" level="3" %}}
@z

@x
Insights includes users who sign in with an account associated with your
organization. To include the rest,
[enforce sign-in](/manuals/desktop/enterprise/enforce-sign-in/_index.md).
@y
Insights includes users who sign in with an account associated with your
organization. To include the rest,
[enforce sign-in](/manuals/desktop/enterprise/enforce-sign-in/_index.md).
@z

@x
{{% /question %}}
@y
{{% /question %}}
@z

@x
{{% question title="Why does Insights show no data?" level="3" %}}
@y
{{% question title="Why does Insights show no data?" level="3" %}}
@z

@x
Insights may show no data until you verify your organization's domain.
[Verify the
domain](/manuals/security/provisioning/domain-management.md).
@y
Insights may show no data until you verify your organization's domain.
[Verify the
domain](/manuals/security/provisioning/domain-management.md).
@z

@x
{{% /question %}}
@y
{{% /question %}}
@z

@x
### Companies
@y
### Companies
@z

@x
{{% question title="Can I use a parent company if some of my organizations don't have a Docker Business subscription?" level="4" %}}
@y
{{% question title="Can I use a parent company if some of my organizations don't have a Docker Business subscription?" level="4" %}}
@z

@x
Yes, but you can only add organizations with a Docker Business subscription
to a company. For more details, see [Add more organizations](/manuals/accounts/company/new-company.md#add-more-organizations).
@y
Yes, but you can only add organizations with a Docker Business subscription
to a company. For more details, see [Add more organizations](/manuals/accounts/company/new-company.md#add-more-organizations).
@z

@x
{{% /question %}}
@y
{{% /question %}}
@z

@x
{{% question title="What happens if one of my organizations downgrades from Docker Business, but I still need access as a company owner?" level="4" %}}
@y
{{% question title="What happens if one of my organizations downgrades from Docker Business, but I still need access as a company owner?" level="4" %}}
@z

@x
To access and manage a nested organization, it must have a Docker Business
subscription. If an organization downgrades from Docker Business, its owner must
manage it outside of the company. For more details, see
[Add more organizations](/manuals/accounts/company/new-company.md#add-more-organizations).
@y
To access and manage a nested organization, it must have a Docker Business
subscription. If an organization downgrades from Docker Business, its owner must
manage it outside of the company. For more details, see
[Add more organizations](/manuals/accounts/company/new-company.md#add-more-organizations).
@z

@x
{{% /question %}}
@y
{{% /question %}}
@z

@x
{{% question title="Do company owners occupy a subscription seat?" level="4" %}}
@y
{{% question title="Do company owners occupy a subscription seat?" level="4" %}}
@z

@x
Company owners don't occupy a seat unless one of the following is true:
@y
Company owners don't occupy a seat unless one of the following is true:
@z

@x
- They are added as a member of an organization under your company
- SSO is enabled and the company owner signs in through SSO, which
  automatically adds them as an organization member
@y
- They are added as a member of an organization under your company
- SSO is enabled and the company owner signs in through SSO, which
  automatically adds them as an organization member
@z

@x
When you first create a company, your account is both a company owner and an
organization owner, so it occupies a seat as long as you remain an organization
owner. To free up that seat,
[assign another user as the organization owner](/manuals/accounts/organization/manage/members.md#update-member-role)
and remove yourself from the organization. You keep full administrative access
as a company owner without using a subscription seat.
@y
When you first create a company, your account is both a company owner and an
organization owner, so it occupies a seat as long as you remain an organization
owner. To free up that seat,
[assign another user as the organization owner](/manuals/accounts/organization/manage/members.md#update-member-role)
and remove yourself from the organization. You keep full administrative access
as a company owner without using a subscription seat.
@z

@x
{{% /question %}}
@y
{{% /question %}}
@z

@x
{{% question title="What permissions does the company owner have in the associated/nested organizations?" level="4" %}}
@y
{{% question title="What permissions does the company owner have in the associated/nested organizations?" level="4" %}}
@z

@x
Company owners can navigate to the **Organizations** page to view all their
nested organizations in a single location. They can also view or edit
organization members and change single sign-on (SSO) and System for
Cross-domain Identity Management (SCIM) settings. Changes to company settings
impact all users in each organization under the company.
@y
Company owners can navigate to the **Organizations** page to view all their
nested organizations in a single location. They can also view or edit
organization members and change single sign-on (SSO) and System for
Cross-domain Identity Management (SCIM) settings. Changes to company settings
impact all users in each organization under the company.
@z

@x
For more information, see [Roles and permissions](/manuals/security/roles-and-permissions.md).
@y
For more information, see [Roles and permissions](/manuals/security/roles-and-permissions.md).
@z

@x
{{% /question %}}
@y
{{% /question %}}
@z
