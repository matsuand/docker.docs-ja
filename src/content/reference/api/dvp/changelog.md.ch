%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
description: Docker Verified Publisher API changelog
title: Docker Verified Publisher API changelog
linkTitle: Changelog
keywords: docker dvp, dvp, whats new, release notes, api, changelog
@y
description: Docker Verified Publisher API changelog
title: Docker Verified Publisher API changelog
linkTitle: Changelog
keywords: docker dvp, dvp, whats new, release notes, api, changelog
@z

@x
Here you can learn about the latest changes, new features, bug fixes, and known
issues for Docker Verified Publisher API.
@y
Here you can learn about the latest changes, new features, bug fixes, and known
issues for Docker Verified Publisher API.
@z

@x
## 2026-12-15
@y
## 2026-12-15
@z

@x
### New
@y
### New
@z

@x
- Rename the API to Docker Verified Publishers API and release version 1.1.0
- Add the `GET /namespaces/{namespace}/reports` and
  `GET /namespaces/{namespace}/reports/{filename}` endpoints
- Add the `POST /v2/auth/token` endpoint
@y
- Rename the API to Docker Verified Publishers API and release version 1.1.0
- Add the `GET /namespaces/{namespace}/reports` and
  `GET /namespaces/{namespace}/reports/{filename}` endpoints
- Add the `POST /v2/auth/token` endpoint
@z

@x
### Deprecated
@y
### Deprecated
@z

@x
- Deprecate the discovery and namespace data endpoints. See
  [Deprecated endpoints](deprecated.md).
- Deprecate the `POST /v2/users/login` endpoint
@y
- Deprecate the discovery and namespace data endpoints. See
  [Deprecated endpoints](deprecated.md).
- Deprecate the `POST /v2/users/login` endpoint
@z

@x
### Changed
@y
### Changed
@z

@x
- Change the base URL to `https://hub.docker.com/api/publisher/proxylytics/v1`
@y
- Change the base URL to `https://hub.docker.com/api/publisher/proxylytics/v1`
@z

@x
## 2025-06-27
@y
## 2025-06-27
@z

@x
### New
@y
### New
@z

@x
- Create changelog
@y
- Create changelog
@z
