<p align="center"><img src="images/banner-vi.png" alt="SDK HiTechCloud AI Gateway"></p>

# Showcase: SDK HiTechCloud AI Gateway

[English](SHOWCASE.md) · **Tiếng Việt** · [Về README](../../README.vi.md)

Gọi mô hình chat, embedding, ảnh, âm thanh và video của HiTechCloud AI Hub từ 11 ngôn ngữ.

Tải về: [PowerPoint](hitechcloud-ai-sdk-vi.pptx) · [PDF](hitechcloud-ai-sdk-vi.pdf)

## Một khoá cho nhiều loại mô hình

| Trước đây | Với dự án này |
| --- | --- |
| Mỗi loại mô hình lại thêm một HTTP client và một khoá | Một client gọi được chat, ảnh, giọng nói, video và rerank bằng một khoá |
| Thử lại một lệnh POST có thể chạy sinh nội dung hai lần và tốn tiền hai lần | Lệnh tính phí không tự chạy lại sau lỗi 5xx hoặc lỗi mạng |
| Mỗi ngôn ngữ trong công ty lại phải viết một client riêng | Một manifest sinh ra 11 client cùng nhóm hàm, cùng cách hoạt động |
| Mỗi script xử lý hết giờ và giới hạn tần suất một kiểu | Hết giờ sau 30 giây, thử lại tối đa 3 lần, lỗi có kiểu ở mọi ngôn ngữ |

## Gọi được những gì

<img src="images/features-vi.png" alt="Chat và Responses; Ảnh và giọng nói; Tác vụ video; Embedding và rerank; Một API, 11 ngôn ngữ; Thử lại có kiểm soát">

## Từ khoá API đến câu trả lời đầu tiên

<img src="images/flow-vi.png" alt="Tạo khoá → Chọn mô hình → Gửi yêu cầu → Trừ số dư">

## Kho mã gồm những gì

| Thành phần | Nhiệm vụ |
| --- | --- |
| 11 thư mục ngôn ngữ | Mã nguồn client, README, ví dụ và unit test cho từng ngôn ngữ |
| sdk-manifest.json | Mô tả API dùng để sinh mọi client: 23 endpoint |
| Nhóm endpoint: 10 | models, chat, responses, embeddings, images và các nhóm khác |
| hitechcloud-ai-laravel | Gói Laravel riêng, xây trên client PHP |
| GitHub release | Gói đã build, mã kiểm tra và ghi chú thay đổi của từng phiên bản |

## Gọi API lần đầu trong vài phút

1. Tạo khoá API tại ai-hub.hitechcloud.vn
2. Cài gói cho ngôn ngữ của bạn, xem bảng Cài đặt
3. Đặt các biến môi trường như bên dưới
4. Chạy tệp mẫu trong thư mục examples của ngôn ngữ bạn dùng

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

## Trước khi chạy thật

- **Đang triển khai.** Gateway vẫn đang triển khai, hãy kiểm tra khoá của bạn dùng được mô hình nào trước khi phụ thuộc vào nó
- **Chưa có trong SDK.** Sửa ảnh, chép lời và dịch âm thanh chưa được sinh; hãy dùng phương thức request chung
- **Chưa có trên mọi registry.** PHP và Rust có trên registry công khai; npm, PyPI, Maven, NuGet, RubyGems và pub.dev cài từ bản release

## Xem trước bài giới thiệu

[<img src="images/deck-vi.png" alt="Xem trước bài giới thiệu">](hitechcloud-ai-sdk-vi.pdf)
