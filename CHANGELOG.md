# Changelog

All notable changes to this project are documented here. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the project uses [Semantic Versioning](https://semver.org/).

## [0.1.0] - 2026-12-27

### Added
- First release of the HiTechCloud Storage SDK in 8 languages (typescript, python, go, php, java, csharp, ruby, rust), generated from one service manifest by `hitechcloud-sdk-generator`.
- 20 endpoints in 2 groups, each verified against the service source code.
- Bearer API key authentication; configuration from `HITECHCLOUD_*` environment variables.
- Bounded retries (429 always; 502/503/504 and network errors for idempotent requests) honouring `Retry-After`, exponential backoff with jitter, typed errors with machine-readable codes.
- Unit tests with mocked HTTP for every endpoint, CI (lint and tests; CodeQL code scanning is enabled for the repository) and a release workflow that publishes packages only when registry tokens are configured.
