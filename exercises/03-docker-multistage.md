# 03 — Docker multi stage build

## Thực hành
1. Tạo Dockerfile có stage `build` dùng Maven + JDK 17 để chạy `mvn --batch-mode verify` và tạo executable JAR.
2. Tạo stage runtime chỉ chứa JRE 17 phù hợp kiến trúc, copy duy nhất JAR cần chạy; chạy dưới user không phải root.
3. Thêm `.dockerignore` loại `.git`, `target`, IDE files; thiết kế layer để tận dụng dependency cache.
4. Build image, chạy map port 8080, đặt `APP_ENVIRONMENT=docker-lab`; gọi API và các Actuator health endpoint.
5. So sánh kích thước image multi stage và image có Maven/JDK; dùng `docker history` để xem layer.
6. Dừng container, đọc logs, inspect user/port/env; thử port conflict và app fail health.
7. Thêm Docker `HEALTHCHECK` phù hợp với image base; xử lý graceful SIGTERM.
8. Gắn tag local và commit SHA; giải thích vì sao tag mutable khác image digest.

## Hoàn thành khi
- Build sạch từ source, runtime image không mang Maven/source/build cache.
- Container non-root, API và readiness health hoạt động.
- Biết build args dành cho build-time, env dành cho runtime; không bake secrets vào image.
