# 06 — Publish image lên GHCR

## Thực hành
1. Mở rộng CI trên nhánh chính/tag release để build multi stage image.
2. Tag image theo commit SHA; không dùng `latest` làm định danh duy nhất release.
3. Dùng `GITHUB_TOKEN` với permission package tối thiểu để publish GHCR.
4. Pull image từ registry và chạy local; xác nhận `/actuator/health/readiness`.
5. Học scan CVE và SBOM; ghi nhận cách xử lý finding, không tắt scanner để pipeline xanh.
6. Lưu digest artifact/deployment metadata để biết chính xác release nào đã chạy.

## Hoàn thành khi
- Image được build/publish tự động từ source đã test.
- Có thể pull đúng commit image và chạy độc lập với Maven/source.
- Workflow không chứa credential dài hạn.
