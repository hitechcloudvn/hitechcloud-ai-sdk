//! Example: credentials come from `HITECHCLOUD_AI_KEY`.
//! Run with `cargo run --example basic`.

use hitechcloud_ai::{Client, Options};

#[tokio::main(flavor = "current_thread")]
async fn main() -> Result<(), Box<dyn std::error::Error>> {
    let client = Client::new(Options::default())?;
    let result = client.models().list_models(Default::default()).await?;
    println!("{result}");
    Ok(())
}
