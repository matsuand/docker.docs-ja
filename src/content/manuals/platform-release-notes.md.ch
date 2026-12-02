%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
title: Accounts and admin release notes
linkTitle: Release notes
description: >-
  Learn about new features, bug fixes, and breaking changes for Docker accounts
  and admin features, including Docker Home, billing, security, and
  subscriptions.
keywords: accounts, admin, Docker Home, billing, subscription, security,
  release notes, what's new
@y
title: Accounts and admin release notes
linkTitle: Release notes
description: >-
  Learn about new features, bug fixes, and breaking changes for Docker accounts
  and admin features, including Docker Home, billing, security, and
  subscriptions.
keywords: accounts, admin, Docker Home, billing, subscription, security,
  release notes, what's new
@z

@x
This page lists new features, enhancements, known issues, and bug fixes for
Docker accounts and admin features, including Docker Home, billing, security,
and subscriptions.
@y
This page lists new features, enhancements, known issues, and bug fixes for
Docker accounts and admin features, including Docker Home, billing, security,
and subscriptions.
@z

@x
## 2026-11-03
@y
## 2026-11-03
@z

@x
### New
@y
### New
@z

@x
- [Docker Offload](/manuals/offload/_index.md) is now included with a
  [Docker Agentic Platform](/manuals/subscription-billing/plans/docker-agentic-platform.md)
  subscription for individual accounts. You pay for the time the cloud
  sandbox runs. Organizations can still subscribe to
  [Docker Offload v1](/manuals/offload/v1/_index.md).
@y
- [Docker Offload](/manuals/offload/_index.md) is now included with a
  [Docker Agentic Platform](/manuals/subscription-billing/plans/docker-agentic-platform.md)
  subscription for individual accounts. You pay for the time the cloud
  sandbox runs. Organizations can still subscribe to
  [Docker Offload v1](/manuals/offload/v1/_index.md).
@z

@x
## 2026-11-02
@y
## 2026-11-02
@z

@x
### Bug fixes and enhancements
@y
### Bug fixes and enhancements
@z

@x
- [Converting a user account into an organization](/manuals/accounts/organization/setup/convert-account.md)
  emails the new owner.
@y
- [Converting a user account into an organization](/manuals/accounts/organization/setup/convert-account.md)
  emails the new owner.
@z

@x
## 2026-10-29
@y
## 2026-10-29
@z

@x
### Bug fixes and enhancements
@y
### Bug fixes and enhancements
@z

@x
- Severity choices on the
  [support request form](https://app.docker.com/support/contact) use longer
  labels that describe the impact of each level.
- The support request form **Legal** topic includes **DMCA takedown
  requests**.
@y
- Severity choices on the
  [support request form](https://app.docker.com/support/contact) use longer
  labels that describe the impact of each level.
- The support request form **Legal** topic includes **DMCA takedown
  requests**.
@z

@x
## 2026-10-28
@y
## 2026-10-28
@z

@x
### Bug fixes and enhancements
@y
### Bug fixes and enhancements
@z

@x
- You can
  [assign a license to a team](/manuals/accounts/organization/manage/manage-licenses.md#teams)
 as long as you have sufficient licenses remaining for all team members who do not already hold a license. Docker only assigns a license to
  members who don't already have one.
- If you add seats without a street address on file, Docker opens the
  address form and asks you to add it, instead of failing with a generic
  error.
- [Billing details](/manuals/subscription-billing/manage/details.md)
  show addresses that have no city.
@y
- You can
  [assign a license to a team](/manuals/accounts/organization/manage/manage-licenses.md#teams)
 as long as you have sufficient licenses remaining for all team members who do not already hold a license. Docker only assigns a license to
  members who don't already have one.
- If you add seats without a street address on file, Docker opens the
  address form and asks you to add it, instead of failing with a generic
  error.
- [Billing details](/manuals/subscription-billing/manage/details.md)
  show addresses that have no city.
@z

@x
## 2026-10-26
@y
## 2026-10-26
@z

@x
### Bug fixes and enhancements
@y
### Bug fixes and enhancements
@z

@x
- Support cases show **PENDING SUPPORT** and **PENDING CUSTOMER** instead
  of **OPEN** and **ACTION REQUIRED**.
@y
- Support cases show **PENDING SUPPORT** and **PENDING CUSTOMER** instead
  of **OPEN** and **ACTION REQUIRED**.
@z

@x
## 2026-10-22
@y
## 2026-10-22
@z

@x
### Bug fixes and enhancements
@y
### Bug fixes and enhancements
@z

@x
- Access token revocation emails include the revocation date.
  Organization access token emails also include the organization name.
@y
- Access token revocation emails include the revocation date.
  Organization access token emails also include the organization name.
@z

@x
## 2026-10-16
@y
## 2026-10-16
@z

@x
### Bug fixes and enhancements
@y
### Bug fixes and enhancements
@z

@x
- Users with a custom role that includes the **Manage repositories** and
  **Manage organization access tokens** permissions can
  [create an organization access token](/manuals/security/access-tokens/organization-access-tokens.md#create-an-organization-access-token)
  scoped to all repositories in the organization. A role with only **View
  repositories** can't.
@y
- Users with a custom role that includes the **Manage repositories** and
  **Manage organization access tokens** permissions can
  [create an organization access token](/manuals/security/access-tokens/organization-access-tokens.md#create-an-organization-access-token)
  scoped to all repositories in the organization. A role with only **View
  repositories** can't.
@z

@x
## 2026-10-15
@y
## 2026-10-15
@z

@x
### New
@y
### New
@z

@x
- Custom roles now include the
  [Manage licenses](/manuals/security/roles-and-permissions/custom-roles/permissions-reference.md#licensing)
  permission, so owners can delegate assigning and revoking member
  licenses and managing automatic assignment. The permission doesn't
  include changing the organization's license count by buying more,
  dropping some, or otherwise resizing the pool.
- You can now create a
  [personal access token](/manuals/security/access-tokens/personal-access-tokens.md#create)
  with **Allow Cloud Sandboxes access** (`sandbox:use`) on its own, or
  with one repository permission. Select **No repository access** when
  the token should not access repositories.
@y
- Custom roles now include the
  [Manage licenses](/manuals/security/roles-and-permissions/custom-roles/permissions-reference.md#licensing)
  permission, so owners can delegate assigning and revoking member
  licenses and managing automatic assignment. The permission doesn't
  include changing the organization's license count by buying more,
  dropping some, or otherwise resizing the pool.
- You can now create a
  [personal access token](/manuals/security/access-tokens/personal-access-tokens.md#create)
  with **Allow Cloud Sandboxes access** (`sandbox:use`) on its own, or
  with one repository permission. Select **No repository access** when
  the token should not access repositories.
@z

@x
## 2026-09-30
@y
## 2026-09-30
@z

@x
### Bug fixes and enhancements
@y
### Bug fixes and enhancements
@z

@x
- Accounts that already have cloud sandboxes skip
  [Docker Agentic Platform](/manuals/subscription-billing/plans/docker-agentic-platform.md)
  checkout.
@y
- Accounts that already have cloud sandboxes skip
  [Docker Agentic Platform](/manuals/subscription-billing/plans/docker-agentic-platform.md)
  checkout.
@z

@x
## 2026-09-29
@y
## 2026-09-29
@z

@x
### New
@y
### New
@z

@x
- Organization owners can now
  [assign a license to a team](/manuals/accounts/organization/manage/manage-licenses.md#teams).
  Every member of the team receives the license, including people who join the
  team later. Each member uses one license per product.
- The
  [Licenses page](/manuals/accounts/organization/manage/manage-licenses.md#view-licenses)
  in Docker Home shows how many licenses are available and whether they are
  assigned to teams or to individual members.
@y
- Organization owners can now
  [assign a license to a team](/manuals/accounts/organization/manage/manage-licenses.md#teams).
  Every member of the team receives the license, including people who join the
  team later. Each member uses one license per product.
- The
  [Licenses page](/manuals/accounts/organization/manage/manage-licenses.md#view-licenses)
  in Docker Home shows how many licenses are available and whether they are
  assigned to teams or to individual members.
@z

@x
## 2026-09-28
@y
## 2026-09-28
@z

@x
### Bug fixes and enhancements
@y
### Bug fixes and enhancements
@z

@x
- [Creating a team](/manuals/accounts/organization/manage/manage-a-team.md#create-a-team)
  in Docker Home opens that team's page.
- The
  [member list CSV](/manuals/accounts/organization/manage/members.md#export-a-member-list-csv)
  includes a **Licenses** column when the organization has at least one active
  license pool. The column lists each member's assigned licenses.
@y
- [Creating a team](/manuals/accounts/organization/manage/manage-a-team.md#create-a-team)
  in Docker Home opens that team's page.
- The
  [member list CSV](/manuals/accounts/organization/manage/members.md#export-a-member-list-csv)
  includes a **Licenses** column when the organization has at least one active
  license pool. The column lists each member's assigned licenses.
@z

@x
## 2026-09-24
@y
## 2026-09-24
@z

@x
### New
@y
### New
@z

@x
- You can now subscribe to the
  [Docker Agentic Platform](/manuals/subscription-billing/plans/docker-agentic-platform.md)
  pay-as-you-go plan with an individual account to run agents in cloud
  sandboxes. Compute is metered by the second while a sandbox runs.
@y
- You can now subscribe to the
  [Docker Agentic Platform](/manuals/subscription-billing/plans/docker-agentic-platform.md)
  pay-as-you-go plan with an individual account to run agents in cloud
  sandboxes. Compute is metered by the second while a sandbox runs.
@z

@x
### Bug fixes and enhancements
@y
### Bug fixes and enhancements
@z

@x
- The [support request form](https://app.docker.com/support/contact) **Legal**
  topic includes **PII/Sensitive information**, **Service abuse**, and
  **Trademark takedowns**.
@y
- The [support request form](https://app.docker.com/support/contact) **Legal**
  topic includes **PII/Sensitive information**, **Service abuse**, and
  **Trademark takedowns**.
@z

@x
## 2026-09-14
@y
## 2026-09-14
@z

@x
### New
@y
### New
@z

@x
- Organization owners can now
  [export a member list](/manuals/accounts/organization/manage/members.md#export-a-member-list-csv)
  from Docker Home and receive the CSV by email. Docker generates the file
  asynchronously and emails a download link to the owner.
@y
- Organization owners can now
  [export a member list](/manuals/accounts/organization/manage/members.md#export-a-member-list-csv)
  from Docker Home and receive the CSV by email. Docker generates the file
  asynchronously and emails a download link to the owner.
@z

@x
## 2026-08-20
@y
## 2026-08-20
@z

@x
### New
@y
### New
@z

@x
- [Docker Verified Publisher](/manuals/subscription-billing/plans/docker-verified-publisher.md)
  Starter and Growth plans are now available via self-serve. Organizations
  can apply and subscribe without contacting sales.
@y
- [Docker Verified Publisher](/manuals/subscription-billing/plans/docker-verified-publisher.md)
  Starter and Growth plans are now available via self-serve. Organizations
  can apply and subscribe without contacting sales.
@z

@x
## 2026-08-14
@y
## 2026-08-14
@z

@x
### New
@y
### New
@z

@x
- Administrators can now
  [select a product license when inviting a member](/manuals/accounts/organization/manage/manage-licenses.md#licenses-and-invites).
  Docker assigns the license when the invitee accepts.
@y
- Administrators can now
  [select a product license when inviting a member](/manuals/accounts/organization/manage/manage-licenses.md#licenses-and-invites).
  Docker assigns the license when the invitee accepts.
@z

@x
## 2026-07-31
@y
## 2026-07-31
@z

@x
### New
@y
### New
@z

@x
- Administrators can now create
  [OIDC connections](/manuals/security/authentication/oidc-connections/_index.md)
  so GitHub Actions workflows authenticate to Docker with short-lived tokens
  instead of stored personal or organization access tokens. Available for
  Docker Team, Docker Business, Docker Hardened Images, and Docker Sponsored
  Open Source organizations.
@y
- Administrators can now create
  [OIDC connections](/manuals/security/authentication/oidc-connections/_index.md)
  so GitHub Actions workflows authenticate to Docker with short-lived tokens
  instead of stored personal or organization access tokens. Available for
  Docker Team, Docker Business, Docker Hardened Images, and Docker Sponsored
  Open Source organizations.
@z

@x
## 2026-06-18
@y
## 2026-06-18
@z

@x
### New
@y
### New
@z

@x
- Custom roles now include
  [AI Governance permissions](/manuals/security/roles-and-permissions/custom-roles/permissions-reference.md#ai-governance)
  so owners can delegate policy management to other users and teams.
@y
- Custom roles now include
  [AI Governance permissions](/manuals/security/roles-and-permissions/custom-roles/permissions-reference.md#ai-governance)
  so owners can delegate policy management to other users and teams.
@z

@x
## 2026-06-02
@y
## 2026-06-02
@z

@x
### New
@y
### New
@z

@x
- Administrators can now provision products to organization members with
  [licenses](/manuals/accounts/organization/manage/manage-licenses.md).
  Licenses were introduced with AI Governance. Owners can assign or revoke
  them from the Members page, or turn on automatic assignment when a member
  first uses a supported product.
@y
- Administrators can now provision products to organization members with
  [licenses](/manuals/accounts/organization/manage/manage-licenses.md).
  Licenses were introduced with AI Governance. Owners can assign or revoke
  them from the Members page, or turn on automatic assignment when a member
  first uses a supported product.
@z

@x
## 2026-05-19
@y
## 2026-05-19
@z

@x
### New
@y
### New
@z

@x
- You can now purchase
  [Gordon Plus, Max, and Ultra plans](/manuals/ai/gordon/usage-limits.md)
  for individual accounts from the billing portal in Docker Home.
- Organizations can now purchase
  [DHI Select](/manuals/subscription-billing/plans/dhi.md) repositories via
  self-serve from the billing portal in Docker Home.
@y
- You can now purchase
  [Gordon Plus, Max, and Ultra plans](/manuals/ai/gordon/usage-limits.md)
  for individual accounts from the billing portal in Docker Home.
- Organizations can now purchase
  [DHI Select](/manuals/subscription-billing/plans/dhi.md) repositories via
  self-serve from the billing portal in Docker Home.
@z

@x
## 2026-05-12
@y
## 2026-05-12
@z

@x
### New
@y
### New
@z

@x
- [AI Governance](/manuals/subscription-billing/plans/ai-governance.md) is
  now available. Administrators can purchase licenses through sales,
  [assign them to members](/manuals/accounts/organization/manage/manage-licenses.md),
  and enforce
  [organization policies](/manuals/ai/governance/organization/policies/_index.md) for
  Docker AI products from Docker Home.
@y
- [AI Governance](/manuals/subscription-billing/plans/ai-governance.md) is
  now available. Administrators can purchase licenses through sales,
  [assign them to members](/manuals/accounts/organization/manage/manage-licenses.md),
  and enforce
  [organization policies](/manuals/ai/governance/organization/policies/_index.md) for
  Docker AI products from Docker Home.
@z

@x
## 2026-03-03
@y
## 2026-03-03
@z

@x
### New
@y
### New
@z

@x
- [DHI Select](/manuals/subscription-billing/plans/dhi.md) is now available
  as a Docker Hardened Images plan for organizations that need SLA-backed
  patching and compliance-ready images.
@y
- [DHI Select](/manuals/subscription-billing/plans/dhi.md) is now available
  as a Docker Hardened Images plan for organizations that need SLA-backed
  patching and compliance-ready images.
@z

@x
## 2026-02-18
@y
## 2026-02-18
@z

@x
### New
@y
### New
@z

@x
- Administrators can now
  [configure DVP analytics settings](/manuals/docker-hub/repos/manage/trusted-content/insights-analytics.md#configure-dvp-analytics-settings)
  for consuming domain and benchmark report allocations in the Admin
  Console.
@y
- Administrators can now
  [configure DVP analytics settings](/manuals/docker-hub/repos/manage/trusted-content/insights-analytics.md#configure-dvp-analytics-settings)
  for consuming domain and benchmark report allocations in the Admin
  Console.
@z

@x
## 2026-02-13
@y
## 2026-02-13
@z

@x
### New
@y
### New
@z

@x
- Administrators can now control whether organization members can push content
  to their personal namespaces on Docker Hub with
  [namespace access control](/manuals/desktop/enterprise/hardened-desktop/namespace-access.md).
- Administrators can now prevent creating public repositories within
  organization namespaces using the
  [Disable public repositories](/manuals/docker-hub/settings.md#disable-creation-of-public-repos)
  setting.
@y
- Administrators can now control whether organization members can push content
  to their personal namespaces on Docker Hub with
  [namespace access control](/manuals/desktop/enterprise/hardened-desktop/namespace-access.md).
- Administrators can now prevent creating public repositories within
  organization namespaces using the
  [Disable public repositories](/manuals/docker-hub/settings.md#disable-creation-of-public-repos)
  setting.
@z

@x
## 2026-01-27
@y
## 2026-01-27
@z

@x
### New
@y
### New
@z

@x
- Administrators can now use an allow list with
  [Image Access Management](/manuals/desktop/enterprise/hardened-desktop/image-access-management.md)
  to approve specific repositories that bypass image access controls.
@y
- Administrators can now use an allow list with
  [Image Access Management](/manuals/desktop/enterprise/hardened-desktop/image-access-management.md)
  to approve specific repositories that bypass image access controls.
@z

@x
## 2025-11-04
@y
## 2025-11-04
@z

@x
### New
@y
### New
@z

@x
- Owners can now create
  [custom roles](/manuals/security/roles-and-permissions/custom-roles/_index.md)
  and assign them to members and teams.
@y
- Owners can now create
  [custom roles](/manuals/security/roles-and-permissions/custom-roles/_index.md)
  and assign them to members and teams.
@z

@x
## 2025-10-28
@y
## 2025-10-28
@z

@x
### New
@y
### New
@z

@x
- Docker Business subscribers can now add
  [Premium Support](/manuals/support/_index.md#paid-subscription-support),
  with faster response times and 24/7 availability.
@y
- Docker Business subscribers can now add
  [Premium Support](/manuals/support/_index.md#paid-subscription-support),
  with faster response times and 24/7 availability.
@z

@x
## 2025-10-22
@y
## 2025-10-22
@z

@x
### New
@y
### New
@z

@x
- Organizations can now
  [pay by invoice](/manuals/subscription-billing/manage/payment-method.md#pay-by-invoice).
@y
- Organizations can now
  [pay by invoice](/manuals/subscription-billing/manage/payment-method.md#pay-by-invoice).
@z

@x
## 2025-10-14
@y
## 2025-10-14
@z

@x
### Bug fixes and enhancements
@y
### Bug fixes and enhancements
@z

@x
- Docker Home now keeps
  [activity logs](/manuals/accounts/organization/activity-logs.md#access-activity-logs)
  for 30 days. Use the Docker Hub API to retrieve older events.
@y
- Docker Home now keeps
  [activity logs](/manuals/accounts/organization/activity-logs.md#access-activity-logs)
  for 30 days. Use the Docker Hub API to retrieve older events.
@z

@x
## 2025-10-07
@y
## 2025-10-07
@z

@x
### Bug fixes and enhancements
@y
### Bug fixes and enhancements
@z

@x
- Organization management has moved out of Docker Hub. Manage organizations in
  Docker Home.
@y
- Organization management has moved out of Docker Hub. Manage organizations in
  Docker Home.
@z

@x
## 2025-06-30
@y
## 2025-06-30
@z

@x
### New
@y
### New
@z

@x
- Organization owners can now
  [export Docker Desktop user data](/manuals/accounts/organization/insights.md#export-docker-desktop-user-data)
  from Insights as a CSV file.
@y
- Organization owners can now
  [export Docker Desktop user data](/manuals/accounts/organization/insights.md#export-docker-desktop-user-data)
  from Insights as a CSV file.
@z

@x
## 2025-06-23
@y
## 2025-06-23
@z

@x
### Bug fixes and enhancements
@y
### Bug fixes and enhancements
@z

@x
- [Organization access tokens](/manuals/security/access-tokens/organization-access-tokens.md)
  now work with Docker Scout.
@y
- [Organization access tokens](/manuals/security/access-tokens/organization-access-tokens.md)
  now work with Docker Scout.
@z

@x
## 2025-06-18
@y
## 2025-06-18
@z

@x
### New
@y
### New
@z

@x
- Organization owners can now
  [resend invitations in bulk](/manuals/accounts/organization/manage/members.md#manage-invitations)
  from the Members page.
@y
- Organization owners can now
  [resend invitations in bulk](/manuals/accounts/organization/manage/members.md#manage-invitations)
  from the Members page.
@z

@x
## 2025-06-10
@y
## 2025-06-10
@z

@x
### Bug fixes and enhancements
@y
### Bug fixes and enhancements
@z

@x
- [Activity logs](/manuals/accounts/organization/activity-logs.md) now record
  single sign-on connection changes, and changes to SCIM and just-in-time
  provisioning.
@y
- [Activity logs](/manuals/accounts/organization/activity-logs.md) now record
  single sign-on connection changes, and changes to SCIM and just-in-time
  provisioning.
@z

@x
## 2025-05-12
@y
## 2025-05-12
@z

@x
### New
@y
### New
@z

@x
- You can now connect
  [more than one identity provider](/manuals/security/authentication/single-sign-on/connect.md#configure-multiple-idps)
  to a single sign-on domain. Users choose a provider when they sign in with
  SSO.
@y
- You can now connect
  [more than one identity provider](/manuals/security/authentication/single-sign-on/connect.md#configure-multiple-idps)
  to a single sign-on domain. Users choose a provider when they sign in with
  SSO.
@z

@x
## 2025-04-30
@y
## 2025-04-30
@z

@x
### New
@y
### New
@z

@x
- You can now pay for a subscription with a
  [verified US bank account](/manuals/subscription-billing/manage/payment-method.md#verify-a-bank-account).
@y
- You can now pay for a subscription with a
  [verified US bank account](/manuals/subscription-billing/manage/payment-method.md#verify-a-bank-account).
@z

@x
## 2025-04-22
@y
## 2025-04-22
@z

@x
### Bug fixes and enhancements
@y
### Bug fixes and enhancements
@z

@x
- [Personal access tokens](/manuals/security/access-tokens/personal-access-tokens.md)
  now transfer to the organization owners when you
  [convert a user account into an organization](/manuals/accounts/organization/setup/convert-account.md).
@y
- [Personal access tokens](/manuals/security/access-tokens/personal-access-tokens.md)
  now transfer to the organization owners when you
  [convert a user account into an organization](/manuals/accounts/organization/setup/convert-account.md).
@z

@x
## 2025-04-08
@y
## 2025-04-08
@z

@x
### New
@y
### New
@z

@x
- Organization owners can now onboard an organization with
  [guided setup](/manuals/accounts/organization/setup/onboard.md#onboard-with-guided-setup)
  in Docker Home.
@y
- Organization owners can now onboard an organization with
  [guided setup](/manuals/accounts/organization/setup/onboard.md#onboard-with-guided-setup)
  in Docker Home.
@z

@x
## 2025-04-01
@y
## 2025-04-01
@z

@x
### New
@y
### New
@z

@x
- [Organization access tokens](/manuals/security/access-tokens/organization-access-tokens.md)
  are now generally available.
- Single sign-on now supports the
  [`dockerSessionMinutes` attribute](/manuals/security/authentication/single-sign-on/connect.md#sso-attributes),
  so a session can follow the identity provider timeout.
- Administrators can now
  [track whether users comply with Docker Desktop settings policies](/manuals/desktop/enterprise/hardened-desktop/settings-management/compliance-reporting.md)
  from Docker Home (Early Access). Compliance status is reported by Docker
  Desktop version 4.40 and later.
@y
- [Organization access tokens](/manuals/security/access-tokens/organization-access-tokens.md)
  are now generally available.
- Single sign-on now supports the
  [`dockerSessionMinutes` attribute](/manuals/security/authentication/single-sign-on/connect.md#sso-attributes),
  so a session can follow the identity provider timeout.
- Administrators can now
  [track whether users comply with Docker Desktop settings policies](/manuals/desktop/enterprise/hardened-desktop/settings-management/compliance-reporting.md)
  from Docker Home (Early Access). Compliance status is reported by Docker
  Desktop version 4.40 and later.
@z

@x
## 2025-03-12
@y
## 2025-03-12
@z

@x
### New
@y
### New
@z

@x
- You can now
  [disconnect a linked Google or GitHub account](/manuals/accounts/individual/manage-account.md#manage-connected-accounts)
  from Account settings.
@y
- You can now
  [disconnect a linked Google or GitHub account](/manuals/accounts/individual/manage-account.md#manage-connected-accounts)
  from Account settings.
@z

@x
## 2025-03-11
@y
## 2025-03-11
@z

@x
### New
@y
### New
@z

@x
- [Organization access tokens](/manuals/security/access-tokens/reference.md#organization-access-token-scopes)
  now include repository scopes and organization management scopes for members,
  invites, and groups.
@y
- [Organization access tokens](/manuals/security/access-tokens/reference.md#organization-access-token-scopes)
  now include repository scopes and organization management scopes for members,
  invites, and groups.
@z

@x
## 2025-02-21
@y
## 2025-02-21
@z

@x
### Bug fixes and enhancements
@y
### Bug fixes and enhancements
@z

@x
- Organization access tokens now work with Docker Build Cloud and the Docker
  Hub APIs. Company owners can manage them.
@y
- Organization access tokens now work with Docker Build Cloud and the Docker
  Hub APIs. Company owners can manage them.
@z

@x
## 2025-02-11
@y
## 2025-02-11
@z

@x
### New
@y
### New
@z

@x
- Docker Home and the Docker Admin Console are now generally available.
@y
- Docker Home and the Docker Admin Console are now generally available.
@z

@x
## 2025-01-31
@y
## 2025-01-31
@z

@x
### Bug fixes and enhancements
@y
### Bug fixes and enhancements
@z

@x
- Docker began collecting VAT for all European countries on March 1, 2025. See
  [Sales tax exemption and VAT](/manuals/subscription-billing/manage/tax-certificate.md).
@y
- Docker began collecting VAT for all European countries on March 1, 2025. See
  [Sales tax exemption and VAT](/manuals/subscription-billing/manage/tax-certificate.md).
@z

@x
## 2025-01-30
@y
## 2025-01-30
@z

@x
### New
@y
### New
@z

@x
- Installing Docker Desktop via the PKG installer is now generally available.
- Enforcing sign-in via configuration profiles is now generally available.
@y
- Installing Docker Desktop via the PKG installer is now generally available.
- Enforcing sign-in via configuration profiles is now generally available.
@z

@x
## 2025-01-10
@y
## 2025-01-10
@z

@x
### Bug fixes and enhancements
@y
### Bug fixes and enhancements
@z

@x
- [Activity logs](/manuals/accounts/organization/activity-logs.md) now record
  when a settings policy is created, updated, deleted, or transferred.
@y
- [Activity logs](/manuals/accounts/organization/activity-logs.md) now record
  when a settings policy is created, updated, deleted, or transferred.
@z

@x
## 2024-12-10
@y
## 2024-12-10
@z

@x
### New
@y
### New
@z

@x
- New Docker subscriptions are now available. For more information, see
  [Docker subscriptions and features](https://www.docker.com/pricing?ref=Docs&refAction=DocsPlatformReleaseNotes)
  and
  [Announcing Upgraded Docker Plans: Simpler, More Value, Better Development and Productivity](https://www.docker.com/blog/november-2024-updated-plans-announcement/).
@y
- New Docker subscriptions are now available. For more information, see
  [Docker subscriptions and features](https://www.docker.com/pricing?ref=Docs&refAction=DocsPlatformReleaseNotes)
  and
  [Announcing Upgraded Docker Plans: Simpler, More Value, Better Development and Productivity](https://www.docker.com/blog/november-2024-updated-plans-announcement/).
@z

@x
## 2024-11-18
@y
## 2024-11-18
@z

@x
### New
@y
### New
@z

@x
- Administrators can now:
  - Enforce sign-in with
    [configuration profiles](/manuals/desktop/enterprise/enforce-sign-in/methods.md#configuration-profiles-method-mac-only)
    (Early Access).
  - Enforce sign-in for more than one organization at a time (Early Access).
  - Deploy Docker Desktop for Mac in bulk with the
    [PKG installer](/manuals/desktop/enterprise/enterprise-deployment/pkg-install-and-configure.md)
    (Early Access).
  - [Use Desktop Settings Management via the Docker Admin Console](/manuals/desktop/enterprise/hardened-desktop/settings-management/configure-admin-console.md)
    (Early Access).
@y
- Administrators can now:
  - Enforce sign-in with
    [configuration profiles](/manuals/desktop/enterprise/enforce-sign-in/methods.md#configuration-profiles-method-mac-only)
    (Early Access).
  - Enforce sign-in for more than one organization at a time (Early Access).
  - Deploy Docker Desktop for Mac in bulk with the
    [PKG installer](/manuals/desktop/enterprise/enterprise-deployment/pkg-install-and-configure.md)
    (Early Access).
  - [Use Desktop Settings Management via the Docker Admin Console](/manuals/desktop/enterprise/hardened-desktop/settings-management/configure-admin-console.md)
    (Early Access).
@z

@x
### Bug fixes and enhancements
@y
### Bug fixes and enhancements
@z

@x
- Enhanced Container Isolation (ECI) has been improved to:
  - Permit administrators to
    [turn off Docker socket mount restrictions](/manuals/desktop/enterprise/hardened-desktop/enhanced-container-isolation/config.md#allowing-all-containers-to-mount-the-docker-socket).
  - Support wildcard tags when using the
    [`allowedDerivedImages` setting](/manuals/desktop/enterprise/hardened-desktop/enhanced-container-isolation/config.md#docker-socket-mount-permissions-for-derived-images).
@y
- Enhanced Container Isolation (ECI) has been improved to:
  - Permit administrators to
    [turn off Docker socket mount restrictions](/manuals/desktop/enterprise/hardened-desktop/enhanced-container-isolation/config.md#allowing-all-containers-to-mount-the-docker-socket).
  - Support wildcard tags when using the
    [`allowedDerivedImages` setting](/manuals/desktop/enterprise/hardened-desktop/enhanced-container-isolation/config.md#docker-socket-mount-permissions-for-derived-images).
@z

@x
## 2024-11-11
@y
## 2024-11-11
@z

@x
### New
@y
### New
@z

@x
- [Personal access tokens](/manuals/security/access-tokens/personal-access-tokens.md)
  (PATs) now support expiration dates.
@y
- [Personal access tokens](/manuals/security/access-tokens/personal-access-tokens.md)
  (PATs) now support expiration dates.
@z

@x
## 2024-10-15
@y
## 2024-10-15
@z

@x
### New
@y
### New
@z

@x
- Beta: You can now create
  [organization access tokens](/manuals/security/access-tokens/organization-access-tokens.md)
  (OATs) to enhance security for organizations and streamline access
  management for organizations in the Docker Admin Console.
@y
- Beta: You can now create
  [organization access tokens](/manuals/security/access-tokens/organization-access-tokens.md)
  (OATs) to enhance security for organizations and streamline access
  management for organizations in the Docker Admin Console.
@z

@x
## 2024-08-29
@y
## 2024-08-29
@z

@x
### New
@y
### New
@z

@x
- Deploying Docker Desktop via the
  [MSI installer](/manuals/desktop/enterprise/enterprise-deployment/msi-install-and-configure.md)
  is now generally available.
- Two new methods to
  [enforce sign-in](/manuals/desktop/enterprise/enforce-sign-in/_index.md)
  (Windows registry key and `.plist` file) are now generally available.
@y
- Deploying Docker Desktop via the
  [MSI installer](/manuals/desktop/enterprise/enterprise-deployment/msi-install-and-configure.md)
  is now generally available.
- Two new methods to
  [enforce sign-in](/manuals/desktop/enterprise/enforce-sign-in/_index.md)
  (Windows registry key and `.plist` file) are now generally available.
@z

@x
## 2024-08-24
@y
## 2024-08-24
@z

@x
### New
@y
### New
@z

@x
- Administrators can now view
  [organization Insights](/manuals/accounts/organization/insights.md).
@y
- Administrators can now view
  [organization Insights](/manuals/accounts/organization/insights.md).
@z

@x
## 2024-07-17
@y
## 2024-07-17
@z

@x
### New
@y
### New
@z

@x
- You can now centrally access and manage Docker products in
  [Docker Home](https://app.docker.com).
@y
- You can now centrally access and manage Docker products in
  [Docker Home](https://app.docker.com).
@z
