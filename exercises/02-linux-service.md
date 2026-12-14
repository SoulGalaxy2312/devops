# 02 — Quản lý Spring Boot bằng systemd

Yêu cầu Linux có systemd. macOS không chạy systemd.

## Thực hành
1. Tạo user hệ thống `springdemo`, thư mục release `/opt/devops-demo/releases/<version>` và symlink `current`.
2. Copy JAR do `mvn package` tạo vào release directory.
3. Viết `/etc/systemd/system/devops-demo.service`: user/group riêng, working directory, `EnvironmentFile`, restart policy và giới hạn quyền.
4. Đặt `SERVER_PORT=8080` và `APP_ENVIRONMENT=linux-lab` trong env file; phân quyền để chỉ root/service user đọc.
5. `systemctl daemon-reload`, start/status; xem `journalctl -u devops-demo` và gọi readiness endpoint.
6. Kết thúc process để kiểm tra restart; sửa cấu hình sai để luyện debug.
7. Cài release mới bằng symlink swap; nếu lỗi quay về release cũ và restart.

## Hoàn thành khi
- Service chạy non-root, tự restart hợp lý và log đọc được.
- Có thể triển khai và rollback mà không ghi đè JAR cũ.
