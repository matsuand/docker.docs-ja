%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

% __SUBDIR__ 対応 / .md リンクへの (no slash) 対応

@x
title: Set up SCIM provisioning
linkTitle: Set up
description: >-
  Configure SCIM user provisioning and role mapping for Docker with Okta or
  Microsoft Entra ID.
keywords: SCIM setup, user provisioning, role mapping, Okta, Microsoft Entra ID,
  identity provider, Docker Home
@y
title: Set up SCIM provisioning
linkTitle: Set up
description: >-
  Configure SCIM user provisioning and role mapping for Docker with Okta or
  Microsoft Entra ID.
keywords: SCIM setup, user provisioning, role mapping, Okta, Microsoft Entra ID,
  identity provider, Docker Home
@z

@x
{{< summary-bar feature_name="SSO" >}}
@y
{{< summary-bar feature_name="SSO" >}}
@z

@x
## Supported attributes
@y
## Supported attributes
@z

@x
System for Cross-domain Identity Management (SCIM) uses attributes to sync user
information between your identity provider (IdP) and Docker. Map these
attributes to provision users and prevent duplicate accounts when using single
sign-on (SSO).
@y
System for Cross-domain Identity Management (SCIM) uses attributes to sync user
information between your identity provider (IdP) and Docker. Map these
attributes to provision users and prevent duplicate accounts when using single
sign-on (SSO).
@z

@x
Docker supports the following SCIM attributes:
@y
Docker supports the following SCIM attributes:
@z

@x
| Attribute | Description |
| :--- | :--- |
| `userName` | User's primary email address, used as the unique identifier |
| `externalId` | Identifier for the user in your IdP. SCIM stores the value |
| `name.givenName` | User's first name |
| `name.familyName` | User's surname |
| `active` | Indicates whether a user is enabled. Set to `false` to deprovision a user |
@y
| Attribute | Description |
| :--- | :--- |
| `userName` | User's primary email address, used as the unique identifier |
| `externalId` | Identifier for the user in your IdP. SCIM stores the value |
| `name.givenName` | User's first name |
| `name.familyName` | User's surname |
| `active` | Indicates whether a user is enabled. Set to `false` to deprovision a user |
@z

@x
For additional details about supported attributes and SCIM, see
[Docker Hub API SCIM reference](/reference/api/hub/latest/#tag-scim).
@y
For additional details about supported attributes and SCIM, see
[Docker Hub API SCIM reference](__SUBDIR__/reference/api/hub/latest/#tag-scim).
@z

@x
> [!IMPORTANT]
>
> Just-in-Time (JIT) provisioning is on by default when you configure SSO.
> Before setting up SCIM, review
> [how SCIM works with JIT](./_index.md#choose-how-scim-works-with-jit), then
> decide which method manages provisioning.
@y
> [!IMPORTANT]
>
> Just-in-Time (JIT) provisioning is on by default when you configure SSO.
> Before setting up SCIM, review
> [how SCIM works with JIT](./_index.md#choose-how-scim-works-with-jit), then
> decide which method manages provisioning.
@z

@x
## Enable SCIM in Docker
@y
## Enable SCIM in Docker
@z

@x
To enable SCIM:
@y
To enable SCIM:
@z

@x
1. Sign in to [Docker Home](https://app.docker.com).
1. Select **Identity & auth**, then **SSO and SCIM**.
1. In the **SSO connections** table, select the **Actions** icon for your
   connection, then select **Enable SCIM**.
1. In the **Enable SCIM provisioning** dialog, select **Enable**.
1. Copy the **SCIM Base URL** and **API Token**, then paste the values into
   your IdP.
@y
1. Sign in to [Docker Home](https://app.docker.com).
1. Select **Identity & auth**, then **SSO and SCIM**.
1. In the **SSO connections** table, select the **Actions** icon for your
   connection, then select **Enable SCIM**.
1. In the **Enable SCIM provisioning** dialog, select **Enable**.
1. Copy the **SCIM Base URL** and **API Token**, then paste the values into
   your IdP.
@z

@x
To view the **SCIM Base URL** and **API Token** again, select the **Actions**
icon, then **Edit SCIM**.
@y
To view the **SCIM Base URL** and **API Token** again, select the **Actions**
icon, then **Edit SCIM**.
@z

@x
## Enable SCIM in your IdP
@y
## Enable SCIM in your IdP
@z

@x
The IdP interface may differ from these steps. For more information, see your
IdP's documentation:
@y
The IdP interface may differ from these steps. For more information, see your
IdP's documentation:
@z

@x
- [Okta](https://help.okta.com/en-us/Content/Topics/Apps/Apps_App_Integration_Wizard_SCIM.htm)
- [Microsoft Entra ID](https://learn.microsoft.com/en-us/entra/identity/app-provisioning/user-provisioning)
@y
- [Okta](https://help.okta.com/en-us/Content/Topics/Apps/Apps_App_Integration_Wizard_SCIM.htm)
- [Microsoft Entra ID](https://learn.microsoft.com/en-us/entra/identity/app-provisioning/user-provisioning)
@z

@x
> [!NOTE]
>
> Microsoft Entra ID doesn't support SCIM and OIDC in the same non-gallery
> application. For OIDC connections, create a separate non-gallery application
> for SCIM provisioning.
@y
> [!NOTE]
>
> Microsoft Entra ID doesn't support SCIM and OIDC in the same non-gallery
> application. For OIDC connections, create a separate non-gallery application
> for SCIM provisioning.
@z

@x
{{< tabs >}}
{{< tab name="Okta" >}}
@y
{{< tabs >}}
{{< tab name="Okta" >}}
@z

@x
### Step one: Enable SCIM
@y
### Step one: Enable SCIM
@z

@x
1. Sign in to Okta and select **Admin** to open the admin portal.
1. Open the application you created when you configured your SSO connection.
1. On the application page, select the **General** tab, then
   **Edit App Settings**.
1. Enable SCIM provisioning, then select **Save**.
1. Select **Provisioning**, then **Edit SCIM Connection**.
1. To configure SCIM in Okta, set up your connection using the following
   values and settings:
   - **SCIM connector base URL**: The **SCIM Base URL** from Docker Home
   - **Unique identifier field for users**: `email`
   - **Supported provisioning actions**: **Push New Users** and
     **Push Profile Updates**
   - **Authentication Mode**: **HTTP Header**
   - **Authorization**: The **API Token** from Docker Home
1. Select **Test Connector Configuration**.
1. Review the test results and select **Save**.
@y
1. Sign in to Okta and select **Admin** to open the admin portal.
1. Open the application you created when you configured your SSO connection.
1. On the application page, select the **General** tab, then
   **Edit App Settings**.
1. Enable SCIM provisioning, then select **Save**.
1. Select **Provisioning**, then **Edit SCIM Connection**.
1. To configure SCIM in Okta, set up your connection using the following
   values and settings:
   - **SCIM connector base URL**: The **SCIM Base URL** from Docker Home
   - **Unique identifier field for users**: `email`
   - **Supported provisioning actions**: **Push New Users** and
     **Push Profile Updates**
   - **Authentication Mode**: **HTTP Header**
   - **Authorization**: The **API Token** from Docker Home
1. Select **Test Connector Configuration**.
1. Review the test results and select **Save**.
@z

@x
### Step two: Enable synchronization
@y
### Step two: Enable synchronization
@z

@x
1. In Okta, select **Provisioning**.
1. Select **To App**, then **Edit**.
1. Enable **Create Users**, **Update User Attributes**, and **Deactivate Users**.
1. Select **Save**.
1. Remove unnecessary mappings. The necessary mappings are:
   - Username
   - Given name
   - Family name
   - Email
@y
1. In Okta, select **Provisioning**.
1. Select **To App**, then **Edit**.
1. Enable **Create Users**, **Update User Attributes**, and **Deactivate Users**.
1. Select **Save**.
1. Remove unnecessary mappings. The necessary mappings are:
   - Username
   - Given name
   - Family name
   - Email
@z

@x
Next, [set up role mapping](#set-up-role-mapping).
@y
Next, [set up role mapping](#set-up-role-mapping).
@z

@x
{{< /tab >}}
{{< tab name="Entra ID (OIDC)" >}}
@y
{{< /tab >}}
{{< tab name="Entra ID (OIDC)" >}}
@z

@x
Microsoft does not support SCIM and OIDC in the same non-gallery application.
You must create a second non-gallery application in Entra ID for SCIM
provisioning.
@y
Microsoft does not support SCIM and OIDC in the same non-gallery application.
You must create a second non-gallery application in Entra ID for SCIM
provisioning.
@z

@x
### Step one: Create a separate SCIM app
@y
### Step one: Create a separate SCIM app
@z

@x
1. In the Microsoft Entra admin center, go to **Microsoft Entra ID** >
   **Enterprise Applications** > **New application**.
1. Select **Create your own application**.
1. Name your application and choose
   **Integrate any other application you don't find in the gallery**.
1. Select **Create**.
@y
1. In the Microsoft Entra admin center, go to **Microsoft Entra ID** >
   **Enterprise Applications** > **New application**.
1. Select **Create your own application**.
1. Name your application and choose
   **Integrate any other application you don't find in the gallery**.
1. Select **Create**.
@z

@x
### Step two: Configure SCIM provisioning
@y
### Step two: Configure SCIM provisioning
@z

@x
1. In your new SCIM application, go to **Provisioning** > **Get started**.
1. Set **Provisioning Mode** to **Automatic**.
1. Under **Admin Credentials**:
   - **Tenant URL**: Paste the **SCIM Base URL** from Docker Home.
   - **Secret Token**: Paste the **SCIM API token** from Docker Home.
1. Select **Test Connection** to verify.
1. Select **Save** to store credentials.
@y
1. In your new SCIM application, go to **Provisioning** > **Get started**.
1. Set **Provisioning Mode** to **Automatic**.
1. Under **Admin Credentials**:
   - **Tenant URL**: Paste the **SCIM Base URL** from Docker Home.
   - **Secret Token**: Paste the **SCIM API token** from Docker Home.
1. Select **Test Connection** to verify.
1. Select **Save** to store credentials.
@z

@x
Next, [set up role mapping](#set-up-role-mapping).
@y
Next, [set up role mapping](#set-up-role-mapping).
@z

@x
{{< /tab >}}
{{< tab name="Entra ID (SAML 2.0)" >}}
@y
{{< /tab >}}
{{< tab name="Entra ID (SAML 2.0)" >}}
@z

@x
1. In the Microsoft Entra admin center, go to **Microsoft Entra ID** >
   **Enterprise Applications**, and select your Docker SAML app.
1. Select **Provisioning** > **Get started**.
1. Set **Provisioning Mode** to **Automatic**.
1. Under **Admin Credentials**:
   - **Tenant URL**: Paste the **SCIM Base URL** from Docker Home.
   - **Secret Token**: Paste the **SCIM API token** from Docker Home.
1. Select **Test Connection** to verify.
1. Select **Save** to store credentials.
@y
1. In the Microsoft Entra admin center, go to **Microsoft Entra ID** >
   **Enterprise Applications**, and select your Docker SAML app.
1. Select **Provisioning** > **Get started**.
1. Set **Provisioning Mode** to **Automatic**.
1. Under **Admin Credentials**:
   - **Tenant URL**: Paste the **SCIM Base URL** from Docker Home.
   - **Secret Token**: Paste the **SCIM API token** from Docker Home.
1. Select **Test Connection** to verify.
1. Select **Save** to store credentials.
@z

@x
Next, [set up role mapping](#set-up-role-mapping).
@y
Next, [set up role mapping](#set-up-role-mapping).
@z

@x
{{< /tab >}}
{{< /tabs >}}
@y
{{< /tab >}}
{{< /tabs >}}
@z

@x
## Set up role mapping
@y
## Set up role mapping
@z

@x
You can assign
[Docker roles](/manuals/security/roles-and-permissions/core-roles.md) to users
by adding optional SCIM attributes in your IdP. These attributes override
default role and team values set in your SSO configuration.
@y
You can assign
[Docker roles](/manuals/security/roles-and-permissions/core-roles.md) to users
by adding optional SCIM attributes in your IdP. These attributes override
default role and team values set in your SSO configuration.
@z

@x
> [!NOTE]
>
> Role mappings are supported for both SCIM and Just-in-Time (JIT)
> provisioning. For JIT, role mapping applies only when the user is first
> provisioned.
@y
> [!NOTE]
>
> Role mappings are supported for both SCIM and Just-in-Time (JIT)
> provisioning. For JIT, role mapping applies only when the user is first
> provisioned.
@z

@x
The following table lists the supported optional user-level attributes:
@y
The following table lists the supported optional user-level attributes:
@z

@x
| Attribute | Possible values | Notes |
| :--- | :--- | :--- |
| `dockerRole` | `member`, `editor`, or `owner` | Overrides the default role. If unset, the user has the `member` role |
| `dockerOrg` | Docker organization name, such as `moby` | Overrides the default organization. If `dockerOrg` and `dockerTeam` are set, the user is provisioned to the team in this organization |
| `dockerTeam` | Docker Team name, such as `developers` | Provisions the user to the team in the default or specified organization. SCIM creates the team if it doesn't exist. You can also use [group mapping](group-mapping.md) to assign users to multiple teams or organizations |
@y
| Attribute | Possible values | Notes |
| :--- | :--- | :--- |
| `dockerRole` | `member`, `editor`, or `owner` | Overrides the default role. If unset, the user has the `member` role |
| `dockerOrg` | Docker organization name, such as `moby` | Overrides the default organization. If `dockerOrg` and `dockerTeam` are set, the user is provisioned to the team in this organization |
| `dockerTeam` | Docker Team name, such as `developers` | Provisions the user to the team in the default or specified organization. SCIM creates the team if it doesn't exist. You can also use [group mapping](group-mapping.md) to assign users to multiple teams or organizations |
@z

@x
The external namespace for these attributes is
`urn:ietf:params:scim:schemas:extension:docker:2.0:User`. Enter this value when
you create custom SCIM attributes for Docker in your IdP.
@y
The external namespace for these attributes is
`urn:ietf:params:scim:schemas:extension:docker:2.0:User`. Enter this value when
you create custom SCIM attributes for Docker in your IdP.
@z

@x
{{< tabs >}}
{{< tab name="Okta" >}}
@y
{{< tabs >}}
{{< tab name="Okta" >}}
@z

@x
### Step one: Set up role mapping in Okta
@y
### Step one: Set up role mapping in Okta
@z

@x
1. Set up [SSO](/manuals/security/authentication/single-sign-on/connect.md) and
   SCIM.
1. In the Okta admin portal, go to **Directory**, select **Profile Editor**,
   and then **User (Default)**.
1. Select **Add Attribute** and configure the values for the role, organization,
   or team you want to add. Exact naming isn't required.
1. Return to the **Profile Editor** and select your application.
1. Select **Add Attribute** and enter the required values. The **External Name**
   and **External Namespace** must be exact.
   - The external name values for organization/team/role mapping are
     `dockerOrg`, `dockerTeam`, and `dockerRole`, as listed in the previous
     table.
   - The external namespace is the same for all of them:
     `urn:ietf:params:scim:schemas:extension:docker:2.0:User`.
1. After creating the attributes, navigate to the top of the page and select
   **Mappings**, then **Okta User to YOUR APP**.
1. Go to the newly created attributes and map the variable names to the external
   names, then select **Save Mappings**. If you're using JIT provisioning,
   continue to the following steps.
1. Navigate to **Applications** and select **YOUR APP**.
1. Select **General**, then **SAML Settings**, and **Edit**.
1. Select **Step 2** and configure the mapping from the user attribute to the
   Docker variables.
@y
1. Set up [SSO](/manuals/security/authentication/single-sign-on/connect.md) and
   SCIM.
1. In the Okta admin portal, go to **Directory**, select **Profile Editor**,
   and then **User (Default)**.
1. Select **Add Attribute** and configure the values for the role, organization,
   or team you want to add. Exact naming isn't required.
1. Return to the **Profile Editor** and select your application.
1. Select **Add Attribute** and enter the required values. The **External Name**
   and **External Namespace** must be exact.
   - The external name values for organization/team/role mapping are
     `dockerOrg`, `dockerTeam`, and `dockerRole`, as listed in the previous
     table.
   - The external namespace is the same for all of them:
     `urn:ietf:params:scim:schemas:extension:docker:2.0:User`.
1. After creating the attributes, navigate to the top of the page and select
   **Mappings**, then **Okta User to YOUR APP**.
1. Go to the newly created attributes and map the variable names to the external
   names, then select **Save Mappings**. If you're using JIT provisioning,
   continue to the following steps.
1. Navigate to **Applications** and select **YOUR APP**.
1. Select **General**, then **SAML Settings**, and **Edit**.
1. Select **Step 2** and configure the mapping from the user attribute to the
   Docker variables.
@z

@x
### Step two: Assign roles by user
@y
### Step two: Assign roles by user
@z

@x
1. In the Okta Admin portal, select **Directory**, then **People**.
1. Select **Profile**, then **Edit**.
1. Select **Attributes** and update the attributes to the desired values.
@y
1. In the Okta Admin portal, select **Directory**, then **People**.
1. Select **Profile**, then **Edit**.
1. Select **Attributes** and update the attributes to the desired values.
@z

@x
### Step three: Assign roles by group
@y
### Step three: Assign roles by group
@z

@x
1. In the Okta Admin portal, select **Directory**, then **People**.
1. Select **YOUR GROUP**, then **Applications**.
1. Open **YOUR APPLICATION** and select the **Edit** icon.
1. Update the attributes to the desired values.
@y
1. In the Okta Admin portal, select **Directory**, then **People**.
1. Select **YOUR GROUP**, then **Applications**.
1. Open **YOUR APPLICATION** and select the **Edit** icon.
1. Update the attributes to the desired values.
@z

@x
If a user doesn't already have attributes set up, users who are added to the
group will inherit these attributes upon provisioning.
@y
If a user doesn't already have attributes set up, users who are added to the
group will inherit these attributes upon provisioning.
@z

@x
{{< /tab >}}
{{< tab name="Entra ID (SAML 2.0 and OIDC)" >}}
@y
{{< /tab >}}
{{< tab name="Entra ID (SAML 2.0 and OIDC)" >}}
@z

@x
### Step one: Configure attribute mappings
@y
### Step one: Configure attribute mappings
@z

@x
1. Complete the [SCIM provisioning setup](/manuals/security/provisioning/scim/provision-scim.md#enable-scim-in-docker).
1. In the Microsoft Entra admin center, open **Microsoft Entra ID** >
   **Enterprise Applications**, and select your SCIM application.
1. Go to **Provisioning** > **Mappings** >
   **Provision Microsoft Entra ID Users**.
1. Add or update the following mappings:
   - `userPrincipalName` -> `userName`
   - `mail` -> `emails.value`
   - Optional. Map `dockerRole`, `dockerOrg`, or `dockerTeam` using one of the
     [mapping methods](/manuals/security/provisioning/scim/provision-scim.md#set-up-role-mapping).
1. Remove any unsupported attributes to prevent sync errors.
1. Optional. Go to **Mappings** > **Provision Microsoft Entra ID Groups**:
   - If group provisioning causes errors, set **Enabled** to **No**.
   - If enabling, test group mappings carefully.
1. Select **Save** to apply mappings.
@y
1. Complete the [SCIM provisioning setup](/manuals/security/provisioning/scim/provision-scim.md#enable-scim-in-docker).
1. In the Microsoft Entra admin center, open **Microsoft Entra ID** >
   **Enterprise Applications**, and select your SCIM application.
1. Go to **Provisioning** > **Mappings** >
   **Provision Microsoft Entra ID Users**.
1. Add or update the following mappings:
   - `userPrincipalName` -> `userName`
   - `mail` -> `emails.value`
   - Optional. Map `dockerRole`, `dockerOrg`, or `dockerTeam` using one of the
     [mapping methods](/manuals/security/provisioning/scim/provision-scim.md#set-up-role-mapping).
1. Remove any unsupported attributes to prevent sync errors.
1. Optional. Go to **Mappings** > **Provision Microsoft Entra ID Groups**:
   - If group provisioning causes errors, set **Enabled** to **No**.
   - If enabling, test group mappings carefully.
1. Select **Save** to apply mappings.
@z

@x
### Step two: Choose a role mapping method
@y
### Step two: Choose a role mapping method
@z

@x
You can map `dockerRole`, `dockerOrg`, or `dockerTeam` using one of the
following methods:
@y
You can map `dockerRole`, `dockerOrg`, or `dockerTeam` using one of the
following methods:
@z

@x
#### Expression mapping
@y
#### Expression mapping
@z

@x
Use this method if you only need to assign Docker roles like `member`, `editor`,
or `owner`.
@y
Use this method if you only need to assign Docker roles like `member`, `editor`,
or `owner`.
@z

@x
1. In the **Edit Attribute** view, set the mapping type to **Expression**.
1. In the **Expression** field:
   1. If your App Roles match Docker roles exactly, use:
      `SingleAppRoleAssignment([appRoleAssignments])`
   1. If they don't match, use a switch expression:
      `Switch(SingleAppRoleAssignment([appRoleAssignments]), "My Corp Admins", "owner", "My Corp Editors", "editor", "My Corp Users", "member")`
1. Set:
   - **Target attribute**: `urn:ietf:params:scim:schemas:extension:docker:2.0:User:dockerRole`
   - **Match objects using this attribute**: No
   - **Apply this mapping**: Always
1. Save your changes.
@y
1. In the **Edit Attribute** view, set the mapping type to **Expression**.
1. In the **Expression** field:
   1. If your App Roles match Docker roles exactly, use:
      `SingleAppRoleAssignment([appRoleAssignments])`
   1. If they don't match, use a switch expression:
      `Switch(SingleAppRoleAssignment([appRoleAssignments]), "My Corp Admins", "owner", "My Corp Editors", "editor", "My Corp Users", "member")`
1. Set:
   - **Target attribute**: `urn:ietf:params:scim:schemas:extension:docker:2.0:User:dockerRole`
   - **Match objects using this attribute**: No
   - **Apply this mapping**: Always
1. Save your changes.
@z

@x
> [!WARNING]
>
> You can't use `dockerOrg` or `dockerTeam` with this method. Expression mapping
> is only compatible with one attribute.
@y
> [!WARNING]
>
> You can't use `dockerOrg` or `dockerTeam` with this method. Expression mapping
> is only compatible with one attribute.
@z

@x
#### Direct mapping
@y
#### Direct mapping
@z

@x
Use this method if you need to map multiple attributes (`dockerRole` +
`dockerTeam`).
@y
Use this method if you need to map multiple attributes (`dockerRole` +
`dockerTeam`).
@z

@x
1. For each Docker attribute, choose a unique Entra extension attribute
   (`extensionAttribute1`, `extensionAttribute2`, etc.).
1. In the **Edit Attribute** view:
   - Set mapping type to **Direct**.
   - Set **Source attribute** to your selected extension attribute.
   - Set **Target attribute** to one of:
     - `dockerRole: urn:ietf:params:scim:schemas:extension:docker:2.0:User:dockerRole`
     - `dockerOrg: urn:ietf:params:scim:schemas:extension:docker:2.0:User:dockerOrg`
     - `dockerTeam: urn:ietf:params:scim:schemas:extension:docker:2.0:User:dockerTeam`
   - Set **Apply this mapping** to **Always**.
1. Save your changes.
@y
1. For each Docker attribute, choose a unique Entra extension attribute
   (`extensionAttribute1`, `extensionAttribute2`, etc.).
1. In the **Edit Attribute** view:
   - Set mapping type to **Direct**.
   - Set **Source attribute** to your selected extension attribute.
   - Set **Target attribute** to one of:
     - `dockerRole: urn:ietf:params:scim:schemas:extension:docker:2.0:User:dockerRole`
     - `dockerOrg: urn:ietf:params:scim:schemas:extension:docker:2.0:User:dockerOrg`
     - `dockerTeam: urn:ietf:params:scim:schemas:extension:docker:2.0:User:dockerTeam`
   - Set **Apply this mapping** to **Always**.
1. Save your changes.
@z

@x
Assign extension attribute values with Microsoft Graph.
@y
Assign extension attribute values with Microsoft Graph.
@z

@x
### Step three: Assign users and groups
@y
### Step three: Assign users and groups
@z

@x
For either mapping method:
@y
For either mapping method:
@z

@x
1. In the SCIM app, go to **Users and Groups** > **Add user/group**.
1. Select the users or groups to provision to Docker.
1. Select **Assign**.
@y
1. In the SCIM app, go to **Users and Groups** > **Add user/group**.
1. Select the users or groups to provision to Docker.
1. Select **Assign**.
@z

@x
If you're using expression mapping:
@y
If you're using expression mapping:
@z

@x
1. Go to **App registrations** > your SCIM app > **App Roles**.
1. Create App Roles that match Docker roles.
1. Assign users or groups to App Roles under **Users and Groups**.
@y
1. Go to **App registrations** > your SCIM app > **App Roles**.
1. Create App Roles that match Docker roles.
1. Assign users or groups to App Roles under **Users and Groups**.
@z

@x
If you're using direct mapping:
@y
If you're using direct mapping:
@z

@x
1. Go to [Microsoft Graph Explorer](https://developer.microsoft.com/en-us/graph/graph-explorer)
   and sign in as a tenant admin.
1. Use Microsoft Graph API to assign attribute values. Example PATCH request:
@y
1. Go to [Microsoft Graph Explorer](https://developer.microsoft.com/en-us/graph/graph-explorer)
   and sign in as a tenant admin.
1. Use Microsoft Graph API to assign attribute values. Example PATCH request:
@z

@x
```bash
PATCH https://graph.microsoft.com/v1.0/users/{user-id}
Content-Type: application/json
@y
```bash
PATCH https://graph.microsoft.com/v1.0/users/{user-id}
Content-Type: application/json
@z

@x
{
  "onPremisesExtensionAttributes": {
    "extensionAttribute1": "owner",
    "extensionAttribute2": "moby",
    "extensionAttribute3": "developers"
  }
}
```
@y
{
  "onPremisesExtensionAttributes": {
    "extensionAttribute1": "owner",
    "extensionAttribute2": "moby",
    "extensionAttribute3": "developers"
  }
}
```
@z

@x
> [!NOTE]
>
> You must use a different extension attribute for each SCIM field. Microsoft
> Graph can update these attributes for cloud-only users that haven't
> previously been synchronized from an on-premises directory.
@y
> [!NOTE]
>
> You must use a different extension attribute for each SCIM field. Microsoft
> Graph can update these attributes for cloud-only users that haven't
> previously been synchronized from an on-premises directory.
@z

@x
{{< /tab >}}
{{< /tabs >}}
@y
{{< /tab >}}
{{< /tabs >}}
@z

@x
See the documentation for your IdP for additional details:
@y
See the documentation for your IdP for additional details:
@z

@x
- [Okta](https://help.okta.com/en-us/Content/Topics/users-groups-profiles/usgp-add-custom-user-attributes.htm)
- [Microsoft Entra ID](https://learn.microsoft.com/en-us/entra/identity/app-provisioning/customize-application-attributes#provisioning-a-custom-extension-attribute-to-a-scim-compliant-application)
@y
- [Okta](https://help.okta.com/en-us/Content/Topics/users-groups-profiles/usgp-add-custom-user-attributes.htm)
- [Microsoft Entra ID](https://learn.microsoft.com/en-us/entra/identity/app-provisioning/customize-application-attributes#provisioning-a-custom-extension-attribute-to-a-scim-compliant-application)
@z

@x
## Test SCIM provisioning
@y
## Test SCIM provisioning
@z

@x
After completing role mapping, you can test the configuration manually.
@y
After completing role mapping, you can test the configuration manually.
@z

@x
{{< tabs >}}
{{< tab name="Okta" >}}
@y
{{< tabs >}}
{{< tab name="Okta" >}}
@z

@x
1. In the Okta admin portal, go to **Directory > People**.
1. Select a user you've assigned to your SCIM application.
1. Select **Provision User**.
1. Wait a few seconds, then check the Docker
   **Members** in [Docker Home](https://app.docker.com).
1. If the user doesn't appear, review logs in **Reports > System Log** and
   confirm SCIM settings in the app.
@y
1. In the Okta admin portal, go to **Directory > People**.
1. Select a user you've assigned to your SCIM application.
1. Select **Provision User**.
1. Wait a few seconds, then check the Docker
   **Members** in [Docker Home](https://app.docker.com).
1. If the user doesn't appear, review logs in **Reports > System Log** and
   confirm SCIM settings in the app.
@z

@x
{{< /tab >}}
{{< tab name="Entra ID (OIDC and SAML 2.0)" >}}
@y
{{< /tab >}}
{{< tab name="Entra ID (OIDC and SAML 2.0)" >}}
@z

@x
1. In the Microsoft Entra admin center, go to **Microsoft Entra ID** >
   **Enterprise Applications**, and select your SCIM app.
1. Go to **Provisioning** > **Provision on demand**.
1. Select a user or group and choose **Provision**.
1. Confirm that the user appears in the Docker
   **Members** in [Docker Home](https://app.docker.com).
1. If needed, check **Provisioning logs** for errors.
@y
1. In the Microsoft Entra admin center, go to **Microsoft Entra ID** >
   **Enterprise Applications**, and select your SCIM app.
1. Go to **Provisioning** > **Provision on demand**.
1. Select a user or group and choose **Provision**.
1. Confirm that the user appears in the Docker
   **Members** in [Docker Home](https://app.docker.com).
1. If needed, check **Provisioning logs** for errors.
@z

@x
{{< /tab >}}
{{< /tabs >}}
@y
{{< /tab >}}
{{< /tabs >}}
@z

@x
## Disable SCIM
@y
## Disable SCIM
@z

@x
You can disable SCIM only while JIT provisioning is turned on. When SCIM is
off, users remain in the organization, but changes from your IdP stop
syncing. To deprovision these users, remove them manually from the
organization.
@y
You can disable SCIM only while JIT provisioning is turned on. When SCIM is
off, users remain in the organization, but changes from your IdP stop
syncing. To deprovision these users, remove them manually from the
organization.
@z

@x
1. Sign in to [Docker Home](https://app.docker.com).
1. Select **Identity & auth**, then **SSO and SCIM**.
1. In the **SSO connections** table, select the **Actions** icon.
1. If JIT is off, select **Enable JIT provisioning**, then **Enable**. Open
   the **Actions** menu again.
1. Select **Disable SCIM**.
1. Select **Disable** to confirm.
@y
1. Sign in to [Docker Home](https://app.docker.com).
1. Select **Identity & auth**, then **SSO and SCIM**.
1. In the **SSO connections** table, select the **Actions** icon.
1. If JIT is off, select **Enable JIT provisioning**, then **Enable**. Open
   the **Actions** menu again.
1. Select **Disable SCIM**.
1. Select **Disable** to confirm.
@z

@x
## Next steps
@y
## Next steps
@z

@x
- Set up [Group mapping](/manuals/security/provisioning/scim/group-mapping.md).
- [Troubleshoot provisioning](/manuals/security/provisioning/troubleshoot-provisioning.md).
@y
- Set up [Group mapping](/manuals/security/provisioning/scim/group-mapping.md).
- [Troubleshoot provisioning](/manuals/security/provisioning/troubleshoot-provisioning.md).
@z
