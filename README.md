<p align="center"><img src="docs/presentation/images/banner-en.png" alt="HiTechCloud AI Gateway SDK: Chat, embeddings, images, audio and video models of HiTechCloud AI Hub from 11 languages"></p>

# HiTechCloud AI Gateway SDK

**English** · [Tiếng Việt](README.vi.md)

Client libraries for the AI Gateway of HiTechCloud AI Hub, an OpenAI-compatible API that also accepts the Claude Messages and Gemini formats. For developers who want one key and one prepaid balance for several kinds of models. You need an AI Hub API key; the gateway is still being rolled out.

**Showcase**: [features, flow, components](docs/presentation/SHOWCASE.md) · **Overview deck**: [PowerPoint](docs/presentation/hitechcloud-ai-sdk-en.pptx), [PDF](docs/presentation/hitechcloud-ai-sdk-en.pdf)

<p align="center"><img src="docs/presentation/images/features-en.png" alt="What you can call: Chat and responses; Images and speech; Video jobs; Embeddings and rerank; One API in 11 languages; Careful retries"></p>

## How it works

<p align="center"><img src="docs/presentation/images/flow-en.png" alt="Create a key → Pick a model → Send the request → Balance is charged"></p>

## At a glance

[![CI](https://github.com/hitechcloudvn/hitechcloud-ai-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-ai-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

| Item | Value |
| --- | --- |
| API base URL | `https://ai-hub.hitechcloud.vn/gateway/v1` |
| Authentication | Bearer token: `sk-…`, the `sk-` prefix is optional |
| Portal (keys, settings) | <https://ai-hub.hitechcloud.vn> |
| Documentation | <https://developers.hitechcloud.vn/ai-hub> |
| Laravel package | [hitechcloudvn/hitechcloud-ai-laravel](https://github.com/hitechcloudvn/hitechcloud-ai-laravel) |

## Install

Packages are built and attached to every [GitHub release](https://github.com/hitechcloudvn/hitechcloud-ai-sdk/releases); PHP packages are on Packagist, Rust crates on crates.io, Kotlin artifacts on GitHub Packages, and the Swift package is used straight from the git tag; publishing to npm, PyPI, Maven Central, NuGet, RubyGems and pub.dev is prepared and switches on once those registry accounts are configured.

| Language | Install |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-ai-sdk/releases/download/v0.2.0/hitechcloud-ai-0.2.0.tgz` |
| Python 3.10+ | `pip install "hitechcloud-ai @ git+https://github.com/hitechcloudvn/hitechcloud-ai-sdk@v0.2.0#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-ai-sdk/go@v0.2.0` |
| PHP 8.1+ | `composer require hitechcloud/ai-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/ai-sdk)) |
| Java 17+ | download `hitechcloud-ai-0.2.0.jar` from the release (Maven `vn.hitechcloud:hitechcloud-ai:0.2.0` once published) |
| C# / .NET 8 | download `HiTechCloud.Ai.0.2.0.nupkg` from the release (`dotnet add package HiTechCloud.Ai` once published) |
| Ruby 3.1+ | `gem "hitechcloud-ai", git: "https://github.com/hitechcloudvn/hitechcloud-ai-sdk", tag: "v0.2.0", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-ai` ([crates.io](https://crates.io/crates/hitechcloud-ai)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-ai-kotlin:0.2.0")` from GitHub Packages ([setup](kotlin/README.md#install); Maven Central once published) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-ai-sdk.git", from: "0.2.0")`, product `HiTechCloudAi` |
| Dart 3.3+ / Flutter | `hitechcloud_ai: {git: {url: https://github.com/hitechcloudvn/hitechcloud-ai-sdk.git, path: dart, ref: v0.2.0}}` (`dart pub add hitechcloud_ai` once on pub.dev) |

## Quick start

**TypeScript**

```ts
import { Ai } from "hitechcloud-ai";

const client = new Ai({ apiKey: process.env.HITECHCLOUD_AI_KEY });
const result = await client.models.listModels();
```

**Python**

```python
from hitechcloud_ai import Ai

client = Ai()  # reads HITECHCLOUD_AI_* from the environment
result = client.models.list_models()
```

**Go**

```go
client, err := ai.NewClient(ai.Options{}) // reads HITECHCLOUD_AI_*
result, err := client.Models.ListModels(ctx, nil)
```

**Kotlin**

```kotlin
val client = Ai() // reads HITECHCLOUD_AI_*
val result = client.models.listModels() // suspend
```

**Swift**

```swift
let client = try Ai() // reads HITECHCLOUD_AI_*
let result = try await client.models.listModels()
```

**Dart / Flutter**

```dart
final client = Ai(); // reads HITECHCLOUD_AI_*
final result = await client.models.listModels();
```

Every language folder ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/), [`kotlin/`](kotlin/), [`swift/`](swift/), [`dart/`](dart/)) has its own README, an example and tests.

## Configuration

| Environment variable | Meaning |
|---|---|
| `HITECHCLOUD_AI_URL` | Base URL (default `https://ai-hub.hitechcloud.vn/gateway/v1`) |
| `HITECHCLOUD_AI_KEY` | API key: `sk-…`, the `sk-` prefix is optional |

Every option can also be passed to the client constructor. Requests time out after 30 s. `429` responses are retried for every method and `502`/`503`/`504` or network errors only for idempotent requests (GET, or calls marked idempotent), up to 3 times, honouring `Retry-After` and otherwise using exponential backoff with jitter; a requested wait longer than 30 s is returned as an error instead.

> Create the key in HiTechCloud AI Hub (sign in with HiTechCloud ID), under AI Gateway, API keys tab. The full key is shown once. A key can be limited by quota, model, IP address and expiry date. A wrong key returns `401` with the message `Invalid token`.

## Endpoints

| Group | Method | Path | Description |
|---|---|---|---|
| `models` | GET | `/models` | List models this API key may use. |
| `models` | GET | `/models/{model}` | Retrieve one model. |
| `chat` | POST | `/chat/completions` | OpenAI-compatible chat completion; stream=true returns SSE. **(real, billable or irreversible)** |
| `chat` | POST | `/completions` | Legacy text completion (OpenAI format). **(real, billable or irreversible)** |
| `chat` | POST | `/messages` | Anthropic Claude Messages API format (also accepts x-api-key + anthropic-version headers). **(real, billable or irreversible)** |
| `responses` | POST | `/responses` | OpenAI Responses API (sync, stream or background). **(real, billable or irreversible)** |
| `responses` | GET | `/responses/{response_id}` | Retrieve a (background) response. |
| `responses` | POST | `/responses/compact` | Responses compaction. **(real, billable or irreversible)** |
| `embeddings` | POST | `/embeddings` | Create embeddings. **(real, billable or irreversible)** |
| `images` | POST | `/images/generations` | Generate images. **(real, billable or irreversible)** |
| `audio` | POST | `/audio/speech` | Text to speech; returns audio bytes. **(real, billable or irreversible)** |
| `moderations` | POST | `/moderations` | Moderation check. |
| `rerank` | POST | `/rerank` | Rerank documents against a query (Jina/Cohere format). **(real, billable or irreversible)** |
| `videos` | POST | `/videos` | Create a video generation task (OpenAI videos format). **(real, billable or irreversible)** |
| `videos` | GET | `/videos/{task_id}` | Get a video task. |
| `videos` | GET | `/videos/{task_id}/content` | Download generated video content. |
| `videos` | POST | `/videos/{video_id}/remix` | Remix an existing video. **(real, billable or irreversible)** |
| `videos` | POST | `/video/generations` | Unified video generation task (Kling/Jimeng/… format). **(real, billable or irreversible)** |
| `videos` | GET | `/video/generations/{task_id}` | Get unified video task. |
| `tasks` | POST | `/tasks/{key}` | Submit an async plugin task. **(real, billable or irreversible)** |
| `tasks` | GET | `/tasks/{key}` | Get async task. |
| `tasks` | GET | `/tasks/{key}/artifacts` | List task artifacts. |
| `tasks` | GET | `/tasks/{key}/artifacts/{artifact_key}/content` | Download task artifact. |

Call any other path with the generic `request` method of each client.

## Errors

HTTP errors raise typed errors carrying `status`, the machine-readable `code` from the response body, `message`, `body` and headers: authentication (401), permission denied (403), not found (404), conflict (409), validation (400/422), rate limit (429, with `retryAfter`) and server errors (5xx). Network failures and timeouts raise a network error. The service returns errors as `{"error":{"code":"","message":"…"}}`.

## Limits

30 requests per second per IP at the edge (burst 120). An extra limit per user can apply when it is switched on. Streaming answers may take up to 900 s.

## Development

The SDKs are generated by `hitechcloud-sdk-generator` from [`sdk-manifest.json`](sdk-manifest.json); fix the manifest or the generator rather than editing generated files. CI runs the linters and unit tests of every language plus CodeQL on each pull request.

## Related

[HiTechCloud User API SDK](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Developer docs](https://developers.hitechcloud.vn/sdk) · [Customer MCP](https://developers.hitechcloud.vn/mcp-khach-hang)

## License

[MIT](LICENSE)

## Project documents

[License](LICENSE) · [Security policy](SECURITY.md) · [Contributing](CONTRIBUTING.md) · [Code of conduct](CODE_OF_CONDUCT.md) · [Support](SUPPORT.md) · [Changelog](CHANGELOG.md)
