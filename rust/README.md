# hitechcloud-storage (Rust)

Official Rust SDK for HiTechCloud Storage. Async (Tokio + reqwest with rustls); enable the `blocking` feature for `BlockingClient`.

```toml
[dependencies]
hitechcloud-storage = { git = "https://github.com/hitechcloudvn/hitechcloud-storage-sdk" }
tokio = { version = "1", features = ["macros", "rt-multi-thread"] }
```

```rust
use hitechcloud_storage::{Client, Options};

# async fn run() -> Result<(), hitechcloud_storage::Error> {
let client = Client::new(Options::default())?; // reads HITECHCLOUD_API_URL, HITECHCLOUD_TOKEN
# Ok(()) }
```

See the repository README and https://developers.hitechcloud.vn/sdk.
