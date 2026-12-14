# 09 — CD từ GitHub Actions lên EC2

**Điều kiện đầu vào:** CI ở bài 05 xanh, GHCR image bài 06 pull được, EC2 bài 07 chạy app thủ công, secrets bài 08 đã rõ. Đọc [pipeline design](../docs/pipeline-design.md) và [AWS cost guide](../docs/aws-cost-and-safety.md).

## Phần 1 — Deploy thủ công trước
1. Chọn systemd hoặc Docker Compose để quản lý app trên EC2; chạy app bằng user non-root.
2. Pull image theo digest, không build lại trên EC2; cấp runtime configuration ngoài image.
3. Restart service, đợi `/actuator/health/readiness`, gọi smoke test `/api/hello`.
4. Ghi digest/version đang chạy, lệnh deploy và rollback vào runbook.
5. Deploy version cũ và khôi phục version mới để chứng minh rollback hoạt động.

## Phần 2 — Quyền deploy và kết nối
6. Tạo GitHub OIDC provider trong IAM và role trust policy giới hạn repository, branch/tag và GitHub Environment.
7. Cấp IAM policy nhỏ nhất cho hành động deploy. Không dùng `AdministratorAccess` hay access key dài hạn.
8. Chọn Systems Manager Run Command/Session Manager hoặc SSH. OIDC cấp AWS API credentials, không tự tạo SSH connection.
9. Tách GitHub deploy role khỏi EC2 instance role. Instance role chỉ đọc secret/config cần thiết theo bài 08.

## Phần 3 — Tự động hóa CD
10. Tạo GitHub Environment `staging`, giới hạn branch/tag và dùng approval nếu muốn.
11. Tạo deploy job chỉ chạy sau CI/release thành công; chỉ job đó có `id-token: write`. PR workflow không có quyền AWS.
12. Đưa image digest từ job release sang deploy; xác nhận deploy đúng digest đã scan/publish.
13. Deploy qua transport đã chọn, chạy readiness và smoke test. Job phải fail nếu app không healthy.
14. Giữ digest trước deployment; nếu health fail thì rollback, giữ trạng thái job failed và ghi log đã lọc secret.
15. Thêm concurrency để tránh hai deployment ghi đè nhau; diễn tập deploy lỗi.
16. Teardown EC2 và tài nguyên lab; kiểm tra billing.

## Hoàn thành khi
- Chỉ release được chọn deploy; PR chỉ CI.
- OIDC trust condition và IAM action/resource được giới hạn hẹp; credentials là tạm thời.
- EC2 chạy image theo digest, có health gate, smoke test, rollback và audit trail.
- Secret runtime lấy bằng instance role/secret store, không truyền qua source/image/log.
- Có thể giải thích network path và vì sao một EC2 đơn chưa phải production HA.
