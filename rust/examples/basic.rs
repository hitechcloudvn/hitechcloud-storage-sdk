//! Example: credentials come from `HITECHCLOUD_TOKEN`.
//! Run with `cargo run --example basic`.

use hitechcloud_storage::{Client, Options};

#[tokio::main(flavor = "current_thread")]
async fn main() -> Result<(), Box<dyn std::error::Error>> {
    let client = Client::new(Options::default())?;
    let result = client.services().service().await?;
    println!("{result}");
    Ok(())
}
