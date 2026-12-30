<p align="center"><img src="images/banner-en.png" alt="HiTechCloud Storage SDK"></p>

# HiTechCloud Storage SDK: showcase

**English** · [Tiếng Việt](SHOWCASE.vi.md) · [Back to README](../../README.md)

Buckets, sub-users, usage and S3 keys of HiTechCloud Storage from 11 languages.

Download: [PowerPoint](hitechcloud-storage-sdk-en.pptx) · [PDF](hitechcloud-storage-sdk-en.pdf)

## Buckets and keys on demand

| Before | With this project |
| --- | --- |
| One S3 key is shared by every project | Each project gets a sub-user with its own key |
| The quota is noticed when uploads fail | Usage and metrics can be checked every day |
| The mobile team and the server team read the API differently | Kotlin, Swift and Dart clients follow the same rules as the server ones |
| Error handling means comparing status codes by hand | Errors arrive as types: authentication, not found, rate limit and more |

## Manage the service around your data

<img src="images/features-en.png" alt="Buckets; Sub-users; Key rotation; Usage; 11 generated clients; OTE sandbox">

## A new project needs storage

<img src="images/flow-en.png" alt="Find the service → Create a bucket → Add a sub-user → Upload">

## One manifest, eleven clients

| Part | What it does |
| --- | --- |
| 11 language folders | Client source, README, example and unit tests for each language |
| sdk-manifest.json | The API description that all clients are generated from: 20 endpoints |
| Endpoint groups: 2 | services, cephS3 |
| hitechcloud-storage-laravel | Separate Laravel package built on the PHP client |
| GitHub releases | Built packages, checksums and the changelog of each version |

## From install to first request

1. Create a personal access token at my.hitechcloud.vn (API & MCP)
2. Install the package for your language, see the Install table
3. Set HITECHCLOUD_TOKEN and HITECHCLOUD_ENV=ote
4. Run the example in the examples folder of your language

```bash
# PHP (Packagist) and Rust (crates.io)
composer require hitechcloud/storage-sdk
cargo add hitechcloud-storage

# Python and Go, from the release tag
REPO=github.com/hitechcloudvn/hitechcloud-storage-sdk
pip install "git+https://$REPO@v0.3.0#subdirectory=python"
go get $REPO/go@v0.3.0

export HITECHCLOUD_TOKEN=hbuat_...
export HITECHCLOUD_ENV=ote   # sandbox, remove for production
```

## Limits and duties

- **Not a file client.** Uploads and downloads go through the S3 endpoint with an S3 library
- **Rotation cuts old keys.** Update every application before or right after you rotate the secret
- **Not on every registry yet.** PHP and Rust are on public registries; npm, PyPI, Maven, NuGet, RubyGems and pub.dev install from the release

## Deck preview

[<img src="images/deck-en.png" alt="Deck preview">](hitechcloud-storage-sdk-en.pdf)
