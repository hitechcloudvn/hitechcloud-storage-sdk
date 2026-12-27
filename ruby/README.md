# hitechcloud-storage (Ruby)

Official Ruby SDK for HiTechCloud Storage. Ruby 3.0+, standard library only.

```ruby
# Gemfile
gem "hitechcloud-storage", git: "https://github.com/hitechcloudvn/hitechcloud-storage-sdk", glob: "ruby/*.gemspec"
```

```ruby
require "hitechcloud/storage"

client = HiTechCloudStorage::Client.new # reads HITECHCLOUD_API_URL, HITECHCLOUD_TOKEN
```

Errors inherit from `HiTechCloudStorage::Error` (`APIError` subclasses carry `status`, `code`, `body`, `retry_after`).
See the repository README and https://developers.hitechcloud.vn/sdk.
