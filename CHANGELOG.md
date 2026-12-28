# Changelog

All notable changes to this project are documented here. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the project uses [Semantic Versioning](https://semver.org/).

## [0.3.0] - 2026-12-29

### Added
- Base URL presets: `production` (https://api.hitechcloud.vn/api, default) and `ote` (https://ote.hitechcloud.vn/api), the User API OTE sandbox. The base URL option and `HITECHCLOUD_API_URL` accept a preset name; `HITECHCLOUD_ENV=ote` selects the sandbox when no base URL is set (same names as `hitechcloud-sdk` v2 and `hitechcloud-cli`). Every language exposes the preset table and a resolver.
- README section on OTE: real data read-only, simulated writes with ids 700000000–799999999, `POST /ote/reset`, `GET /ote/state`, <https://ote.hitechcloud.vn/docs>.

### Changed
- Every package of this repository is versioned 0.3.0. A value that is neither a preset name nor an http(s) URL is still rejected as an invalid base URL.

## [0.2.1] - 2026-12-27

### Fixed
- Some packages in the v0.2.0 tag still carried version 0.1.0 (package metadata, User-Agent, generated headers), so release assets did not match the install commands. Every package is now versioned 0.2.1; the code is otherwise unchanged.

## [0.2.0] - 2026-12-27

### Added
- Kotlin, Swift, Dart SDKs with the same runtime behaviour as the other languages (configuration, bounded retries honouring `Retry-After`, typed errors), unit tests against a mocked HTTP server for every endpoint, an example and a README each.
- Kotlin (`vn.hitechcloud:hitechcloud-storage-kotlin`): JVM 8+ and Android, coroutines, kotlinx.serialization, OkHttp; published to GitHub Packages on every release, Maven Central once its secrets exist.
- Swift (`HiTechCloudStorage`): Swift Package Manager straight from the git tag (`Package.swift` at the repository root), async/await on URLSession, iOS 15+, macOS 12+, tvOS 15+, watchOS 8+ and Linux.
- Dart (`hitechcloud_storage`): pure Dart on the `http` package, usable from Flutter on every platform; pub.dev publishing is prepared (automated publishing via OIDC).
- CI jobs: Gradle on JDK 17 and 21, Swift on macOS and Linux, `dart analyze` and `dart test` on the stable SDK.

### Changed
- Every package of this repository is versioned 0.2.0.

## [0.1.0] - 2026-12-27

### Added
- First release of the HiTechCloud Storage SDK in 8 languages (typescript, python, go, php, java, csharp, ruby, rust), generated from one service manifest by `hitechcloud-sdk-generator`.
- 20 endpoints in 2 groups, each verified against the service source code.
- Bearer API key authentication; configuration from `HITECHCLOUD_*` environment variables.
- Bounded retries (429 always; 502/503/504 and network errors for idempotent requests) honouring `Retry-After`, exponential backoff with jitter, typed errors with machine-readable codes.
- Unit tests with mocked HTTP for every endpoint, CI (lint and tests; CodeQL code scanning is enabled for the repository) and a release workflow that publishes packages only when registry tokens are configured.
