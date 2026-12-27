# hitechcloud-storage (Rust)

Official Rust SDK for HiTechCloud Storage. Async (Tokio + reqwest with rustls); enable the `blocking` feature for `BlockingClient`.

```toml
[dependencies]
hitechcloud-storage = "0.1"
tokio = { version = "1", features = ["macros", "rt-multi-thread"] }
```

```rust
use hitechcloud_storage::{Client, Options};

# async fn run() -> Result<(), hitechcloud_storage::Error> {
let client = Client::new(Options::default())?; // reads HITECHCLOUD_API_URL, HITECHCLOUD_TOKEN
# Ok(()) }
```

See the repository README and https://developers.hitechcloud.vn/sdk.
