# hitechcloud-ai (Rust)

Official Rust SDK for HiTechCloud AI Hub — AI Gateway. Async (Tokio + reqwest with rustls); enable the `blocking` feature for `BlockingClient`.

```toml
[dependencies]
hitechcloud-ai = { git = "https://github.com/hitechcloudvn/hitechcloud-ai-sdk" }
tokio = { version = "1", features = ["macros", "rt-multi-thread"] }
```

```rust
use hitechcloud_ai::{Client, Options};

# async fn run() -> Result<(), hitechcloud_ai::Error> {
let client = Client::new(Options::default())?; // reads HITECHCLOUD_AI_URL, HITECHCLOUD_AI_KEY
# Ok(()) }
```

See the repository README and https://developers.hitechcloud.vn/sdk.
