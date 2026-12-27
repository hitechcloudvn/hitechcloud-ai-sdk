> [English](README.md) | **Tiếng Việt**

# SDK HiTechCloud AI Hub — AI Gateway

[![CI](https://github.com/hitechcloudvn/hitechcloud-ai-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-ai-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

API mô hình tương thích OpenAI của HiTechCloud AI Hub (chat, responses, embeddings, ảnh, âm thanh, kiểm duyệt, rerank, video, định dạng Claude Messages và Gemini), trừ vào số dư AI Hub nạp qua hoá đơn trên my.hitechcloud.vn. Đang triển khai.

Bộ SDK chính thức cho **HiTechCloud AI Hub — AI Gateway** bằng 11 ngôn ngữ: TypeScript, Python, Go, PHP, Java, C#, Ruby, Rust, Kotlin, Swift, Dart. Gồm 23 endpoint trong 10 nhóm, sinh từ cùng một manifest nên mọi ngôn ngữ hoạt động giống nhau.

| | |
|---|---|
| URL gốc của API | `https://ai-hub.hitechcloud.vn/gateway/v1` |
| Xác thực | `Authorization: Bearer sk-<token key> (tiền tố sk- tuỳ chọn, server cắt bỏ)` |
| Cổng quản lý (tạo khoá, cấu hình) | <https://ai-hub.hitechcloud.vn> |
| Tài liệu | <https://developers.hitechcloud.vn/ai-hub> |
| Package Laravel | [hitechcloudvn/hitechcloud-ai-laravel](https://github.com/hitechcloudvn/hitechcloud-ai-laravel) |

## Cấu hình

| Biến môi trường | Ý nghĩa |
|---|---|
| `HITECHCLOUD_AI_URL` | URL gốc (mặc định `https://ai-hub.hitechcloud.vn/gateway/v1`) |
| `HITECHCLOUD_AI_KEY` | Khoá API (sk-<token key> (tiền tố sk- tuỳ chọn, server cắt bỏ)) |

Mọi tuỳ chọn đều truyền được vào hàm tạo client. Mỗi yêu cầu hết hạn sau 30 giây. SDK thử lại tối đa 3 lần: `429` với mọi phương thức, `502`/`503`/`504` hoặc lỗi mạng chỉ với yêu cầu idempotent (GET hoặc lời gọi được đánh dấu idempotent); tôn trọng `Retry-After`, nếu không có thì backoff mũ kèm jitter; nếu máy chủ yêu cầu chờ quá 30 giây thì trả lỗi ngay.

## Cài đặt

Gói được build và đính kèm trong từng [GitHub release](https://github.com/hitechcloudvn/hitechcloud-ai-sdk/releases); gói PHP có trên Packagist, crate Rust có trên crates.io, gói Kotlin có trên GitHub Packages, gói Swift dùng thẳng qua tag git; việc đăng lên npm, PyPI, Maven Central, NuGet, RubyGems, pub.dev đã chuẩn bị sẵn và sẽ bật khi có tài khoản/token registry.

| Ngôn ngữ | Cài đặt |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-ai-sdk/releases/download/v0.2.0/hitechcloud-ai-0.2.0.tgz` |
| Python 3.10+ | `pip install "hitechcloud-ai @ git+https://github.com/hitechcloudvn/hitechcloud-ai-sdk@v0.2.0#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-ai-sdk/go@v0.2.0` |
| PHP 8.1+ | `composer require hitechcloud/ai-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/ai-sdk)) |
| Java 17+ | tải `hitechcloud-ai-0.2.0.jar` trong release (Maven `vn.hitechcloud:hitechcloud-ai:0.2.0` khi đã đăng) |
| C# / .NET 8 | tải `HiTechCloud.Ai.0.2.0.nupkg` trong release (`dotnet add package HiTechCloud.Ai` khi đã đăng) |
| Ruby 3.1+ | `gem "hitechcloud-ai", git: "https://github.com/hitechcloudvn/hitechcloud-ai-sdk", tag: "v0.2.0", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-ai` ([crates.io](https://crates.io/crates/hitechcloud-ai)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-ai-kotlin:0.2.0")` từ GitHub Packages ([cấu hình](kotlin/README.md#install); Maven Central khi đã đăng) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-ai-sdk.git", from: "0.2.0")`, product `HiTechCloudAi` |
| Dart 3.3+ / Flutter | `hitechcloud_ai: {git: {url: https://github.com/hitechcloudvn/hitechcloud-ai-sdk.git, path: dart, ref: v0.2.0}}` (`dart pub add hitechcloud_ai` khi đã lên pub.dev) |

Ví dụ nhanh cho từng ngôn ngữ có trong [README.md](README.md#quick-start) và thư mục `examples/` của mỗi ngôn ngữ.

## Danh sách endpoint

| Nhóm | Phương thức | Đường dẫn | Mô tả |
|---|---|---|---|
| `models` | GET | `/models` | Liệt kê mô hình khoá được dùng. |
| `models` | GET | `/models/{model}` | Chi tiết một mô hình. |
| `chat` | POST | `/chat/completions` | Hội thoại tương thích OpenAI; stream=true trả SSE. **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `chat` | POST | `/completions` | Completion dạng văn bản cũ (OpenAI). **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `chat` | POST | `/messages` | Định dạng Claude Messages (nhận cả header x-api-key + anthropic-version). **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `responses` | POST | `/responses` | OpenAI Responses API (đồng bộ, stream hoặc nền). **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `responses` | GET | `/responses/{response_id}` | Lấy kết quả response (chạy nền). |
| `responses` | POST | `/responses/compact` | Nén hội thoại Responses. **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `embeddings` | POST | `/embeddings` | Tạo embeddings. **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `images` | POST | `/images/generations` | Sinh ảnh. **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `audio` | POST | `/audio/speech` | Chuyển văn bản thành giọng nói; trả byte âm thanh. **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `moderations` | POST | `/moderations` | Kiểm duyệt nội dung. |
| `rerank` | POST | `/rerank` | Xếp hạng lại tài liệu theo truy vấn. **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `videos` | POST | `/videos` | Tạo tác vụ sinh video (định dạng OpenAI videos). **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `videos` | GET | `/videos/{task_id}` | Trạng thái tác vụ video. |
| `videos` | GET | `/videos/{task_id}/content` | Tải nội dung video đã sinh. |
| `videos` | POST | `/videos/{video_id}/remix` | Remix video có sẵn. **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `videos` | POST | `/video/generations` | Tác vụ sinh video hợp nhất. **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `videos` | GET | `/video/generations/{task_id}` | Trạng thái tác vụ video hợp nhất. |
| `tasks` | POST | `/tasks/{key}` | Gửi tác vụ bất đồng bộ (plugin). **(tác động thật, có thể tính phí hoặc không hoàn tác)** |
| `tasks` | GET | `/tasks/{key}` | Trạng thái tác vụ. |
| `tasks` | GET | `/tasks/{key}/artifacts` | Danh sách kết quả của tác vụ. |
| `tasks` | GET | `/tasks/{key}/artifacts/{artifact_key}/content` | Tải kết quả tác vụ. |

Gọi các đường dẫn khác bằng phương thức `request` chung của client.

## Lỗi

Lỗi HTTP được ném thành lỗi có kiểu, mang `status`, mã lỗi `code` trong thân phản hồi, `message`, `body` và header: xác thực (401), không đủ quyền (403), không tìm thấy (404), xung đột (409), dữ liệu không hợp lệ (400/422), vượt giới hạn (429, kèm `retryAfter`), lỗi máy chủ (5xx). Lỗi mạng và hết thời gian chờ là lỗi mạng.

## Giới hạn

Edge: 30 lượt/giây/IP (burst 120) trên /gateway/*; gateway áp giới hạn lượt gọi mô hình theo người dùng nếu vận hành bật. Stream được giữ tới 900 giây.

## Phát triển

SDK được sinh bởi `hitechcloud-sdk-generator` từ [`sdk-manifest.json`](sdk-manifest.json); sửa manifest hoặc generator thay vì sửa tệp đã sinh. CI chạy lint, unit test của mọi ngôn ngữ và CodeQL trên từng pull request.

## Liên quan

[SDK HiTechCloud User API](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Tài liệu developers](https://developers.hitechcloud.vn/sdk) · [MCP khách hàng](https://developers.hitechcloud.vn/mcp-khach-hang)

## Giấy phép

[MIT](LICENSE)
