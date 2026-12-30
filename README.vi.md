<p align="center"><img src="docs/presentation/images/banner-vi.png" alt="SDK HiTechCloud Storage: Bucket, người dùng phụ, dung lượng và khoá S3 của HiTechCloud Storage từ 11 ngôn ngữ"></p>

# SDK HiTechCloud Storage

[English](README.md) · **Tiếng Việt**

Bộ thư viện cho dịch vụ lưu trữ trong User API của HiTechCloud: object storage (S3), lưu trữ tệp, HA-NAS và sao lưu. SDK quản lý dịch vụ quanh dữ liệu; việc tải tệp dùng client S3 bất kỳ. Dành cho lập trình viên cần cấp bucket và khoá. Bạn cần token my.hitechcloud.vn.

**Showcase**: [tính năng, luồng xử lý, thành phần](docs/presentation/SHOWCASE.vi.md) · **Bài giới thiệu**: [PowerPoint](docs/presentation/hitechcloud-storage-sdk-vi.pptx), [PDF](docs/presentation/hitechcloud-storage-sdk-vi.pdf)

<p align="center"><img src="docs/presentation/images/features-vi.png" alt="Quản lý dịch vụ quanh dữ liệu: Bucket; Người dùng phụ; Đổi khoá; Dung lượng; 11 client sinh tự động; Sandbox OTE"></p>

## Cách hoạt động

<p align="center"><img src="docs/presentation/images/flow-vi.png" alt="Tìm dịch vụ → Tạo bucket → Thêm người dùng phụ → Tải tệp"></p>

## Thông tin nhanh

[![CI](https://github.com/hitechcloudvn/hitechcloud-storage-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-storage-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

| Mục | Giá trị |
| --- | --- |
| URL gốc của API | `https://api.hitechcloud.vn/api` |
| Xác thực | Bearer token: token cá nhân `hbuat_…`, hoặc JWT |
| Cổng quản lý (tạo khoá, cấu hình) | <https://my.hitechcloud.vn> |
| Tài liệu | <https://developers.hitechcloud.vn/user-api> |
| Sản phẩm | [/cloud-backup-center](https://hitechcloud.vn/cloud-backup-center), [/cloud-object-storage](https://hitechcloud.vn/cloud-object-storage), [/enterprise-file-storage](https://hitechcloud.vn/enterprise-file-storage), [/ha-nas](https://hitechcloud.vn/ha-nas), [/vstorage](https://hitechcloud.vn/vstorage) |
| Package Laravel | [hitechcloudvn/hitechcloud-storage-laravel](https://github.com/hitechcloudvn/hitechcloud-storage-laravel) |

## Cài đặt

Gói được build và đính kèm trong từng [GitHub release](https://github.com/hitechcloudvn/hitechcloud-storage-sdk/releases); gói PHP có trên Packagist, crate Rust có trên crates.io, gói Kotlin có trên GitHub Packages, gói Swift dùng thẳng qua tag git; việc đăng lên npm, PyPI, Maven Central, NuGet, RubyGems, pub.dev đã chuẩn bị sẵn và sẽ bật khi có tài khoản/token registry.

| Ngôn ngữ | Cài đặt |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-storage-sdk/releases/download/v0.3.0/hitechcloud-storage-0.3.0.tgz` |
| Python 3.10+ | `pip install "hitechcloud-storage @ git+https://github.com/hitechcloudvn/hitechcloud-storage-sdk@v0.3.0#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-storage-sdk/go@v0.3.0` |
| PHP 8.1+ | `composer require hitechcloud/storage-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/storage-sdk)) |
| Java 17+ | tải `hitechcloud-storage-0.3.0.jar` trong release (Maven `vn.hitechcloud:hitechcloud-storage:0.3.0` khi đã đăng) |
| C# / .NET 8 | tải `HiTechCloud.Storage.0.3.0.nupkg` trong release (`dotnet add package HiTechCloud.Storage` khi đã đăng) |
| Ruby 3.1+ | `gem "hitechcloud-storage", git: "https://github.com/hitechcloudvn/hitechcloud-storage-sdk", tag: "v0.3.0", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-storage` ([crates.io](https://crates.io/crates/hitechcloud-storage)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-storage-kotlin:0.3.0")` từ GitHub Packages ([cấu hình](kotlin/README.md#install); Maven Central khi đã đăng) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-storage-sdk.git", from: "0.3.0")`, product `HiTechCloudStorage` |
| Dart 3.3+ / Flutter | `hitechcloud_storage: {git: {url: https://github.com/hitechcloudvn/hitechcloud-storage-sdk.git, path: dart, ref: v0.3.0}}` (`dart pub add hitechcloud_storage` khi đã lên pub.dev) |

## Bắt đầu nhanh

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

Mỗi thư mục ngôn ngữ ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/), [`kotlin/`](kotlin/), [`swift/`](swift/), [`dart/`](dart/)) có README riêng, một ví dụ và bộ kiểm thử.

## Cấu hình

| Biến môi trường | Ý nghĩa |
|---|---|
| `HITECHCLOUD_API_URL` | URL gốc hoặc tên preset (mặc định `https://api.hitechcloud.vn/api`) |
| `HITECHCLOUD_ENV` | Preset dùng khi chưa đặt URL gốc: `production` (https://api.hitechcloud.vn/api), `ote` (https://ote.hitechcloud.vn/api) |
| `HITECHCLOUD_TOKEN` | Token: token cá nhân `hbuat_…`, hoặc JWT |

Mọi tuỳ chọn đều truyền được vào hàm tạo client. Mỗi yêu cầu hết hạn sau 30 giây. SDK thử lại tối đa 3 lần: `429` với mọi phương thức, `502`/`503`/`504` hoặc lỗi mạng chỉ với yêu cầu idempotent (GET hoặc lời gọi được đánh dấu idempotent); tôn trọng `Retry-After`, nếu không có thì backoff mũ kèm jitter; nếu máy chủ yêu cầu chờ quá 30 giây thì trả lỗi ngay.

> Tạo token cá nhân tại my.hitechcloud.vn (API & MCP). Nếu cần đăng nhập bằng email, mật khẩu và 2FA, có tự làm mới token, hãy dùng [SDK User API](https://github.com/hitechcloudvn/hitechcloud-sdk).

## Sandbox OTE

`ote` (https://ote.hitechcloud.vn/api) là môi trường thử nghiệm (Operational Test Environment) của User API. Đăng nhập bằng tài khoản hoặc token my.hitechcloud.vn của chính bạn: các endpoint đọc trả dữ liệu thật, chỉ đọc; mọi thao tác ghi (đặt hàng, thanh toán, gia hạn, huỷ, DNS, hạ tầng) được mô phỏng trong sandbox riêng với id 700000000–799999999 và không bao giờ chạm vào tài khoản thật. Đặt lại sandbox bằng `POST /ote/reset`, xem trạng thái bằng `GET /ote/state` (tức `https://ote.hitechcloud.vn/api/ote/reset` và `/ote/state`); phản hồi có header `X-HiTechCloud-Environment: ote`. Tài liệu: <https://ote.hitechcloud.vn/docs>.

Chọn bằng `HITECHCLOUD_ENV=ote` (hoặc `HITECHCLOUD_API_URL=ote`), hoặc trong code:

| Ngôn ngữ | Tuỳ chọn |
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

## Sản phẩm

Lọc dịch vụ theo sản phẩm bằng `servicesByProduct(key)` (TypeScript), `services_by_product(key)` (Python), `ServicesByProduct(ctx, key)` (Go) hoặc `servicesByProduct(key)` (Kotlin, Swift, Dart); hàm gọi `GET /service` và giữ các dịch vụ có `category_url` thuộc sản phẩm.

| Khoá | Sản phẩm | Danh mục trên cổng |
|---|---|---|
| `vstorage` | [vStorage](https://hitechcloud.vn/vstorage) | `vstorage` |
| `cloud-object-storage` | [Cloud Object Storage](https://hitechcloud.vn/cloud-object-storage) | `cloud-object-storage`, `object-storage-s3-hn01` |
| `enterprise-file-storage` | [Enterprise File Storage](https://hitechcloud.vn/enterprise-file-storage) | `enterprise-file-storage` |
| `ha-nas` | [HA-NAS](https://hitechcloud.vn/ha-nas) | `ha-nas` |
| `backup` | [Cloud Backup Center](https://hitechcloud.vn/cloud-backup-center) | `backup-service` |

## Danh sách endpoint

| Nhóm | Phương thức | Đường dẫn | Mô tả |
|---|---|---|---|
| `services` | GET | `/service` | Liệt kê dịch vụ |
| `services` | GET | `/service/{id}` | Chi tiết dịch vụ |
| `services` | GET | `/service/{id}/methods` | Liệt kê thao tác mà dịch vụ hỗ trợ |
| `services` | POST | `/service/{id}/cancel` | Huỷ dịch vụ **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `services` | GET | `/service/{id}/label` | Nhãn dịch vụ |
| `services` | POST | `/service/{id}/label` | Đổi nhãn dịch vụ |
| `services` | POST | `/service/{id}/renew` | Gia hạn dịch vụ thủ công **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `services` | GET | `/service/{id}/cycle` | Liệt kê chu kỳ thanh toán |
| `services` | POST | `/service/{id}/cycle` | Đổi chu kỳ thanh toán |
| `cephS3` | GET | `/service/{id}/s3` | Thông tin kết nối S3 |
| `cephS3` | GET | `/service/{id}/s3/credentials` | Khoá truy cập S3 |
| `cephS3` | GET | `/service/{id}/s3/usage` | Dung lượng S3 |
| `cephS3` | GET | `/service/{id}/s3/metrics` | Số liệu S3 |
| `cephS3` | GET | `/service/{id}/s3/buckets` | Liệt kê bucket |
| `cephS3` | POST | `/service/{id}/s3/buckets` | Tạo bucket |
| `cephS3` | DELETE | `/service/{id}/s3/buckets/{bucket}` | Xoá bucket **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `cephS3` | GET | `/service/{id}/s3/subusers` | Liệt kê người dùng phụ |
| `cephS3` | POST | `/service/{id}/s3/subusers` | Tạo người dùng phụ |
| `cephS3` | DELETE | `/service/{id}/s3/subusers/{subuser}` | Xoá người dùng phụ **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `cephS3` | POST | `/service/{id}/s3/key` | Đổi secret key |

Gọi các đường dẫn khác bằng phương thức `request` chung của client.

## Lỗi

Lỗi HTTP được ném thành lỗi có kiểu, mang `status`, mã lỗi `code` trong thân phản hồi, `message`, `body` và header: xác thực (401), không đủ quyền (403), không tìm thấy (404), xung đột (409), dữ liệu không hợp lệ (400/422), vượt giới hạn (429, kèm `retryAfter`), lỗi máy chủ (5xx). Lỗi mạng và hết thời gian chờ là lỗi mạng. Dịch vụ trả lỗi ở dạng `{"error": ["<code>"]}`.

## Phát triển

SDK được sinh bởi `hitechcloud-sdk-generator` từ [`sdk-manifest.json`](sdk-manifest.json); sửa manifest hoặc generator thay vì sửa tệp đã sinh. CI chạy lint, unit test của mọi ngôn ngữ và CodeQL trên từng pull request.

## Liên quan

[SDK HiTechCloud User API](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Tài liệu developers](https://developers.hitechcloud.vn/sdk) · [MCP khách hàng](https://developers.hitechcloud.vn/mcp-khach-hang)

## Giấy phép

[MIT](LICENSE)

## Tài liệu dự án

[Giấy phép](LICENSE) · [Chính sách bảo mật](SECURITY.md) · [Đóng góp](CONTRIBUTING.md) · [Quy tắc ứng xử](CODE_OF_CONDUCT.md) · [Hỗ trợ](SUPPORT.md) · [Nhật ký thay đổi](CHANGELOG.md)
