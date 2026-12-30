<p align="center"><img src="images/banner-en.png" alt="HiTechCloud AI Gateway SDK"></p>

# HiTechCloud AI Gateway SDK: showcase

**English** · [Tiếng Việt](SHOWCASE.vi.md) · [Back to README](../../README.md)

Chat, embeddings, images, audio and video models of HiTechCloud AI Hub from 11 languages.

Download: [PowerPoint](hitechcloud-ai-sdk-en.pptx) · [PDF](hitechcloud-ai-sdk-en.pdf)

## One key for many kinds of models

| Before | With this project |
| --- | --- |
| Each model type means another HTTP client and another key | One client covers chat, images, speech, video and rerank with one key |
| A retried POST may run a paid generation twice | Paid calls are not repeated after a 5xx or network error |
| Each language in the company needs its own client code | One manifest generates 11 clients with the same groups and behaviour |
| Timeouts and rate limits are handled differently in every script | 30 s timeout, up to 3 retries and typed errors in every language |

## What you can call

<img src="images/features-en.png" alt="Chat and responses; Images and speech; Video jobs; Embeddings and rerank; One API in 11 languages; Careful retries">

## From key to first answer

<img src="images/flow-en.png" alt="Create a key → Pick a model → Send the request → Balance is charged">

## What the repository contains

| Part | What it does |
| --- | --- |
| 11 language folders | Client source, README, example and unit tests for each language |
| sdk-manifest.json | The API description that all clients are generated from: 23 endpoints |
| Endpoint groups: 10 | models, chat, responses, embeddings, images and more |
| hitechcloud-ai-laravel | Separate Laravel package built on the PHP client |
| GitHub releases | Built packages, checksums and the changelog of each version |

## First call in a few minutes

1. Create an API key at ai-hub.hitechcloud.vn
2. Install the package for your language, see the Install table
3. Set the environment variables shown below
4. Run the example in the examples folder of your language

```bash
# PHP (Packagist) and Rust (crates.io)
composer require hitechcloud/ai-sdk
cargo add hitechcloud-ai

# Python and Go, from the release tag
REPO=github.com/hitechcloudvn/hitechcloud-ai-sdk
pip install "git+https://$REPO@v0.2.0#subdirectory=python"
go get $REPO/go@v0.2.0

export HITECHCLOUD_AI_KEY=...
```

## Before you go live

- **Still in rollout.** The gateway is being rolled out, so check which models your key can use before you build on one
- **Not in the SDK.** Image editing, transcription and audio translation are not generated; use the generic request method
- **Not on every registry yet.** PHP and Rust are on public registries; npm, PyPI, Maven, NuGet, RubyGems and pub.dev install from the release

## Deck preview

[<img src="images/deck-en.png" alt="Deck preview">](hitechcloud-ai-sdk-en.pdf)
