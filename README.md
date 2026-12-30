<p align="center"><img src="docs/presentation/images/banner-en.png" alt="HiTechCloud Storage SDK: Buckets, sub-users, usage and S3 keys of HiTechCloud Storage from 11 languages"></p>

# HiTechCloud Storage SDK

**English** · [Tiếng Việt](README.vi.md)

Client libraries for storage services in the HiTechCloud User API: object storage (S3), file storage, HA-NAS and backup. They manage the service around your data; files are moved with any S3 client. For developers who hand out buckets and keys. You need a my.hitechcloud.vn token.

**Showcase**: [features, flow, components](docs/presentation/SHOWCASE.md) · **Overview deck**: [PowerPoint](docs/presentation/hitechcloud-storage-sdk-en.pptx), [PDF](docs/presentation/hitechcloud-storage-sdk-en.pdf)

<p align="center"><img src="docs/presentation/images/features-en.png" alt="Manage the service around your data: Buckets; Sub-users; Key rotation; Usage; 11 generated clients; OTE sandbox"></p>

## How it works

<p align="center"><img src="docs/presentation/images/flow-en.png" alt="Find the service → Create a bucket → Add a sub-user → Upload"></p>

## At a glance

[![CI](https://github.com/hitechcloudvn/hitechcloud-storage-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-storage-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

| Item | Value |
| --- | --- |
| API base URL | `https://api.hitechcloud.vn/api` |
| Authentication | Bearer token: personal access token `hbuat_…`, or a JWT |
| Portal (keys, settings) | <https://my.hitechcloud.vn> |
| Documentation | <https://developers.hitechcloud.vn/user-api> |
| Products | [/cloud-backup-center](https://hitechcloud.vn/cloud-backup-center), [/cloud-object-storage](https://hitechcloud.vn/cloud-object-storage), [/enterprise-file-storage](https://hitechcloud.vn/enterprise-file-storage), [/ha-nas](https://hitechcloud.vn/ha-nas), [/vstorage](https://hitechcloud.vn/vstorage) |
| Laravel package | [hitechcloudvn/hitechcloud-storage-laravel](https://github.com/hitechcloudvn/hitechcloud-storage-laravel) |

## Install

Packages are built and attached to every [GitHub release](https://github.com/hitechcloudvn/hitechcloud-storage-sdk/releases); PHP packages are on Packagist, Rust crates on crates.io, Kotlin artifacts on GitHub Packages, and the Swift package is used straight from the git tag; publishing to npm, PyPI, Maven Central, NuGet, RubyGems and pub.dev is prepared and switches on once those registry accounts are configured.

| Language | Install |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-storage-sdk/releases/download/v0.3.0/hitechcloud-storage-0.3.0.tgz` |
| Python 3.10+ | `pip install "hitechcloud-storage @ git+https://github.com/hitechcloudvn/hitechcloud-storage-sdk@v0.3.0#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-storage-sdk/go@v0.3.0` |
| PHP 8.1+ | `composer require hitechcloud/storage-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/storage-sdk)) |
| Java 17+ | download `hitechcloud-storage-0.3.0.jar` from the release (Maven `vn.hitechcloud:hitechcloud-storage:0.3.0` once published) |
| C# / .NET 8 | download `HiTechCloud.Storage.0.3.0.nupkg` from the release (`dotnet add package HiTechCloud.Storage` once published) |
| Ruby 3.1+ | `gem "hitechcloud-storage", git: "https://github.com/hitechcloudvn/hitechcloud-storage-sdk", tag: "v0.3.0", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-storage` ([crates.io](https://crates.io/crates/hitechcloud-storage)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-storage-kotlin:0.3.0")` from GitHub Packages ([setup](kotlin/README.md#install); Maven Central once published) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-storage-sdk.git", from: "0.3.0")`, product `HiTechCloudStorage` |
| Dart 3.3+ / Flutter | `hitechcloud_storage: {git: {url: https://github.com/hitechcloudvn/hitechcloud-storage-sdk.git, path: dart, ref: v0.3.0}}` (`dart pub add hitechcloud_storage` once on pub.dev) |

## Quick start

**TypeScript**

```ts
import { Storage } from "hitechcloud-storage";

const client = new Storage({ apiKey: process.env.HITECHCLOUD_TOKEN });
const result = await client.services.service();
```

**Python**

```python
from hitechcloud_storage import Storage

client = Storage()  # reads HITECHCLOUD_* from the environment
result = client.services.service()
```

**Go**

```go
client, err := storage.NewClient(storage.Options{}) // reads HITECHCLOUD_*
result, err := client.Services.Service(ctx)
```

**Kotlin**

```kotlin
val client = Storage() // reads HITECHCLOUD_*
val result = client.services.service() // suspend
```

**Swift**

```swift
let client = try Storage() // reads HITECHCLOUD_*
let result = try await client.services.service()
```

**Dart / Flutter**

```dart
final client = Storage(); // reads HITECHCLOUD_*
final result = await client.services.service();
```

Every language folder ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/), [`kotlin/`](kotlin/), [`swift/`](swift/), [`dart/`](dart/)) has its own README, an example and tests.

## Configuration

| Environment variable | Meaning |
|---|---|
| `HITECHCLOUD_API_URL` | Base URL or preset name (default `https://api.hitechcloud.vn/api`) |
| `HITECHCLOUD_ENV` | Preset used when no base URL is set: `production` (https://api.hitechcloud.vn/api), `ote` (https://ote.hitechcloud.vn/api) |
| `HITECHCLOUD_TOKEN` | Token: personal access token `hbuat_…`, or a JWT |

Every option can also be passed to the client constructor. Requests time out after 30 s. `429` responses are retried for every method and `502`/`503`/`504` or network errors only for idempotent requests (GET, or calls marked idempotent), up to 3 times, honouring `Retry-After` and otherwise using exponential backoff with jitter; a requested wait longer than 30 s is returned as an error instead.

> Create a personal access token at my.hitechcloud.vn (API & MCP). To sign in with email, password and 2FA, with automatic refresh, use the [User API SDK](https://github.com/hitechcloudvn/hitechcloud-sdk).

## OTE sandbox

`ote` (https://ote.hitechcloud.vn/api) is the Operational Test Environment of the User API. Sign in with your own my.hitechcloud.vn credentials or token: read endpoints return your real data, read-only; every write (orders, payments, renewals, cancellations, DNS and infrastructure actions) is simulated in a private sandbox with ids 700000000–799999999 and never touches your real account. Reset the sandbox with `POST /ote/reset` and inspect it with `GET /ote/state` (that is `https://ote.hitechcloud.vn/api/ote/reset` and `/ote/state`); responses carry `X-HiTechCloud-Environment: ote`. Reference: <https://ote.hitechcloud.vn/docs>.

Select it with `HITECHCLOUD_ENV=ote` (or `HITECHCLOUD_API_URL=ote`), or in code:

| Language | Option |
|---|---|
| TypeScript | `new Storage({ baseUrl: "ote" })` |
| Python | `Storage(base_url="ote")` |
| Go | `storage.NewClient(storage.Options{BaseURL: "ote"})` |
| PHP | `new StorageClient(['baseUrl' => 'ote'])` |
| Java | `ClientOptions.builder().baseUrl("ote").build()` |
| C# | `new StorageClient(new ClientOptions { BaseUrl = "ote" })` |
| Ruby | `HiTechCloudStorage::Client.new(base_url: "ote")` |
| Rust | `Options { base_url: Some("ote".into()), ..Default::default() }` |
| Kotlin | `Storage(ClientOptions(baseUrl = "ote"))` |
| Swift | `Storage(options: ClientOptions(baseURL: "ote"))` |
| Dart | `Storage(ClientOptions(baseUrl: 'ote'))` |

## Products

Filter your services by product with `servicesByProduct(key)` (TypeScript), `services_by_product(key)` (Python), `ServicesByProduct(ctx, key)` (Go) or `servicesByProduct(key)` (Kotlin, Swift, Dart); the helpers call `GET /service` and keep the services whose `category_url` belongs to the product.

| Key | Product | Portal categories |
|---|---|---|
| `vstorage` | [vStorage](https://hitechcloud.vn/vstorage) | `vstorage` |
| `cloud-object-storage` | [Cloud Object Storage](https://hitechcloud.vn/cloud-object-storage) | `cloud-object-storage`, `object-storage-s3-hn01` |
| `enterprise-file-storage` | [Enterprise File Storage](https://hitechcloud.vn/enterprise-file-storage) | `enterprise-file-storage` |
| `ha-nas` | [HA-NAS](https://hitechcloud.vn/ha-nas) | `ha-nas` |
| `backup` | [Cloud Backup Center](https://hitechcloud.vn/cloud-backup-center) | `backup-service` |

## Endpoints

| Group | Method | Path | Description |
|---|---|---|---|
| `services` | GET | `/service` | List services |
| `services` | GET | `/service/{id}` | Service details |
| `services` | GET | `/service/{id}/methods` | List service methods |
| `services` | POST | `/service/{id}/cancel` | Cancel Service **(real, billable or irreversible)** |
| `services` | GET | `/service/{id}/label` | Service label |
| `services` | POST | `/service/{id}/label` | Change service label |
| `services` | POST | `/service/{id}/renew` | Manual Service Renew **(real, billable or irreversible)** |
| `services` | GET | `/service/{id}/cycle` | List Billing Cycle |
| `services` | POST | `/service/{id}/cycle` | Change Billing Cycle |
| `cephS3` | GET | `/service/{id}/s3` | S3 Connection Info |
| `cephS3` | GET | `/service/{id}/s3/credentials` | S3 Credentials |
| `cephS3` | GET | `/service/{id}/s3/usage` | S3 Usage |
| `cephS3` | GET | `/service/{id}/s3/metrics` | S3 Metrics |
| `cephS3` | GET | `/service/{id}/s3/buckets` | List Buckets |
| `cephS3` | POST | `/service/{id}/s3/buckets` | Create Bucket |
| `cephS3` | DELETE | `/service/{id}/s3/buckets/{bucket}` | Delete Bucket **(real, billable or irreversible)** |
| `cephS3` | GET | `/service/{id}/s3/subusers` | List Sub-users |
| `cephS3` | POST | `/service/{id}/s3/subusers` | Create Sub-user |
| `cephS3` | DELETE | `/service/{id}/s3/subusers/{subuser}` | Delete Sub-user **(real, billable or irreversible)** |
| `cephS3` | POST | `/service/{id}/s3/key` | Rotate Secret Key |

Call any other path with the generic `request` method of each client.

## Errors

HTTP errors raise typed errors carrying `status`, the machine-readable `code` from the response body, `message`, `body` and headers: authentication (401), permission denied (403), not found (404), conflict (409), validation (400/422), rate limit (429, with `retryAfter`) and server errors (5xx). Network failures and timeouts raise a network error. The service returns errors as `{"error": ["<code>"]}`.

## Development

The SDKs are generated by `hitechcloud-sdk-generator` from [`sdk-manifest.json`](sdk-manifest.json); fix the manifest or the generator rather than editing generated files. CI runs the linters and unit tests of every language plus CodeQL on each pull request.

## Related

[HiTechCloud User API SDK](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Developer docs](https://developers.hitechcloud.vn/sdk) · [Customer MCP](https://developers.hitechcloud.vn/mcp-khach-hang)

## License

[MIT](LICENSE)

## Project documents

[License](LICENSE) · [Security policy](SECURITY.md) · [Contributing](CONTRIBUTING.md) · [Code of conduct](CODE_OF_CONDUCT.md) · [Support](SUPPORT.md) · [Changelog](CHANGELOG.md)
