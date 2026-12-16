%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

% __SUBDIR__ 対応

@x
description: Deprecated Docker Verified Publisher API endpoints
keywords: deprecated
title: Deprecated Docker Verified Publisher API endpoints
linkTitle: Deprecated
@y
description: Deprecated Docker Verified Publisher API endpoints
keywords: deprecated
title: Deprecated Docker Verified Publisher API endpoints
linkTitle: Deprecated
@z

@x
This page provides an overview of endpoints that are deprecated in Docker Verified Publisher API.
@y
This page provides an overview of endpoints that are deprecated in Docker Verified Publisher API.
@z

@x
## Endpoint deprecation policy
@y
## Endpoint deprecation policy
@z

@x
As changes are made to Docker there may be times when existing endpoints need to be removed or replaced with newer endpoints. Before an existing endpoint is removed it is labeled as "deprecated" within the documentation. After some time it may be removed.
@y
As changes are made to Docker there may be times when existing endpoints need to be removed or replaced with newer endpoints. Before an existing endpoint is removed it is labeled as "deprecated" within the documentation. After some time it may be removed.
@z

@x
## Deprecated endpoints
@y
## Deprecated endpoints
@z

@x
The following table provides an overview of the current status of deprecated endpoints:
@y
The following table provides an overview of the current status of deprecated endpoints:
@z

@x
**Deprecated**: the endpoint is marked "deprecated" and should no longer be used.
@y
**Deprecated**: the endpoint is marked "deprecated" and should no longer be used.
@z

@x
The endpoint may be removed, disabled, or change behavior in a future release.
@y
The endpoint may be removed, disabled, or change behavior in a future release.
@z

@x
**Removed**: the endpoint was removed, disabled, or hidden.
@y
**Removed**: the endpoint was removed, disabled, or hidden.
@z

@x
| Status     | Feature                                                                                               | Date       |
|------------|-------------------------------------------------------------------------------------------------------|------------|
| Deprecated | [Deprecate discovery and namespace data endpoints](#deprecate-discovery-and-namespace-data-endpoints) | 2026-12-15 |
| Deprecated | [Deprecate legacy login endpoint](#deprecate-legacy-login-endpoint)                                   | 2026-12-15 |
|            | [Create deprecation log table](#create-deprecation-log-table)                                         | 2025-06-27 |
@y
| Status     | Feature                                                                                               | Date       |
|------------|-------------------------------------------------------------------------------------------------------|------------|
| Deprecated | [Deprecate discovery and namespace data endpoints](#deprecate-discovery-and-namespace-data-endpoints) | 2026-12-15 |
| Deprecated | [Deprecate legacy login endpoint](#deprecate-legacy-login-endpoint)                                   | 2026-12-15 |
|            | [Create deprecation log table](#create-deprecation-log-table)                                         | 2025-06-27 |
@z

@x
### Deprecate discovery and namespace data endpoints
@y
### Deprecate discovery and namespace data endpoints
@z

@x
Deprecate the following endpoints. Use the
[Get namespace reports](/reference/api/dvp/latest/operations/getReports/) endpoint instead.
@y
Deprecate the following endpoints. Use the
[Get namespace reports](__SUBDIR__/reference/api/dvp/latest/operations/getReports/) endpoint instead.
@z

@x
- `GET /`
- `GET /namespaces`
- `GET /namespaces/{namespace}`
- `GET /namespaces/{namespace}/pulls`
- `GET /namespaces/{namespace}/repos/{repo}/pulls`
- `GET /namespaces/{namespace}/pulls/exports/years`
- `GET /namespaces/{namespace}/pulls/exports/years/{year}/{timespantype}`
- `GET /namespaces/{namespace}/pulls/exports/years/{year}/{timespantype}/{timespan}`
- `GET /namespaces/{namespace}/pulls/exports/years/{year}/{timespantype}/{timespan}/{dataview}`
- `GET /repos/pulls`
@y
- `GET /`
- `GET /namespaces`
- `GET /namespaces/{namespace}`
- `GET /namespaces/{namespace}/pulls`
- `GET /namespaces/{namespace}/repos/{repo}/pulls`
- `GET /namespaces/{namespace}/pulls/exports/years`
- `GET /namespaces/{namespace}/pulls/exports/years/{year}/{timespantype}`
- `GET /namespaces/{namespace}/pulls/exports/years/{year}/{timespantype}/{timespan}`
- `GET /namespaces/{namespace}/pulls/exports/years/{year}/{timespantype}/{timespan}/{dataview}`
- `GET /repos/pulls`
@z

@x
### Deprecate legacy login endpoint
@y
### Deprecate legacy login endpoint
@z

@x
Deprecate `POST /v2/users/login`, replaced by
[Create access token](/reference/api/dvp/latest/operations/AuthCreateAccessToken/).
@y
Deprecate `POST /v2/users/login`, replaced by
[Create access token](__SUBDIR__/reference/api/dvp/latest/operations/AuthCreateAccessToken/).
@z

@x
### Create deprecation log table
@y
### Create deprecation log table
@z

@x
Reformat page
@y
Reformat page
@z

@x
---
@y
---
@z
