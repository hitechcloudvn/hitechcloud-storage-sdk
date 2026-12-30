<p align="center"><img src="images/banner-vi.png" alt="SDK HiTechCloud Storage"></p>

# Showcase: SDK HiTechCloud Storage

[English](SHOWCASE.md) · **Tiếng Việt** · [Về README](../../README.vi.md)

Bucket, người dùng phụ, dung lượng và khoá S3 của HiTechCloud Storage từ 11 ngôn ngữ.

Tải về: [PowerPoint](hitechcloud-storage-sdk-vi.pptx) · [PDF](hitechcloud-storage-sdk-vi.pdf)

## Có bucket và khoá khi cần

| Trước đây | Với dự án này |
| --- | --- |
| Mọi dự án dùng chung một khoá S3 | Mỗi dự án có người dùng phụ và khoá riêng |
| Chỉ biết hết dung lượng khi tải lên bị lỗi | Dung lượng và số liệu kiểm tra được mỗi ngày |
| Nhóm di động và nhóm máy chủ hiểu API mỗi bên một kiểu | Client Kotlin, Swift, Dart theo cùng quy tắc với client phía máy chủ |
| Xử lý lỗi bằng cách so mã trạng thái từng chỗ | Lỗi có kiểu riêng: xác thực, không tìm thấy, vượt giới hạn và các loại khác |

## Quản lý dịch vụ quanh dữ liệu

<img src="images/features-vi.png" alt="Bucket; Người dùng phụ; Đổi khoá; Dung lượng; 11 client sinh tự động; Sandbox OTE">

## Dự án mới cần chỗ lưu trữ

<img src="images/flow-vi.png" alt="Tìm dịch vụ → Tạo bucket → Thêm người dùng phụ → Tải tệp">

## Một manifest, mười một client

| Thành phần | Nhiệm vụ |
| --- | --- |
| 11 thư mục ngôn ngữ | Mã nguồn client, README, ví dụ và unit test cho từng ngôn ngữ |
| sdk-manifest.json | Mô tả API dùng để sinh mọi client: 20 endpoint |
| Nhóm endpoint: 2 | services, cephS3 |
| hitechcloud-storage-laravel | Gói Laravel riêng, xây trên client PHP |
| GitHub release | Gói đã build, mã kiểm tra và ghi chú thay đổi của từng phiên bản |

## Từ cài đặt đến yêu cầu đầu tiên

1. Tạo token cá nhân tại my.hitechcloud.vn (API & MCP)
2. Cài gói cho ngôn ngữ của bạn, xem bảng Cài đặt
3. Đặt HITECHCLOUD_TOKEN và HITECHCLOUD_ENV=ote
4. Chạy tệp mẫu trong thư mục examples của ngôn ngữ bạn dùng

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

## Giới hạn và trách nhiệm

- **Không phải client tải tệp.** Tải lên, tải xuống đi qua endpoint S3 bằng thư viện S3
- **Đổi khoá là khoá cũ hỏng.** Hãy cập nhật mọi ứng dụng ngay khi đổi secret
- **Chưa có trên mọi registry.** PHP và Rust có trên registry công khai; npm, PyPI, Maven, NuGet, RubyGems và pub.dev cài từ bản release

## Xem trước bài giới thiệu

[<img src="images/deck-vi.png" alt="Xem trước bài giới thiệu">](hitechcloud-storage-sdk-vi.pdf)
