# 10 — Capstone: hoàn chỉnh pipeline và diễn tập sự cố

**Điều kiện đầu vào:** hoàn thành bài 01–09. Hãy dựng lại luồng từ repo sạch theo runbook, không dựa vào thao tác chưa ghi lại.

## Luồng capstone
1. Pull request chạy Java 17/Maven tests trên GitHub Actions; test fail phải chặn merge.
2. Release được chọn build multi stage image, scan image, tạo SBOM và publish GHCR.
3. Ghi lại image digest; cùng digest được deploy, không build lại ở môi trường đích.
4. Deploy job dùng OIDC và IAM least privilege; chỉ chạy cho branch/tag/environment đã cho phép.
5. EC2 dùng app user non-root, instance role riêng và secret store theo bài 08.
6. Deploy chờ readiness rồi gọi smoke test; thất bại thì rollback digest cũ và workflow báo fail.
7. Logs/runbook/audit metadata không để lộ secret; deployment có concurrency guard.

## Diễn tập lỗi
- Cố tình làm test fail: release/deploy phải bị chặn.
- Đưa image digest không tồn tại: deploy phải fail rõ ràng và app hiện tại vẫn chạy.
- Deploy app không ready: health gate fail, rollback được thực hiện.
- Gỡ một IAM permission cần thiết: đọc AccessDenied để xác định quyền thiếu, thêm đúng action/resource.
- Dùng secret giả bị lộ: revoke/rotate, tìm nơi có thể lộ, kiểm tra lại app và workflow.
- Làm disk gần đầy bằng dữ liệu tạm: tìm image/log lớn và dọn an toàn.
- Trigger hai deploy cùng lúc: concurrency phải ngăn ghi đè release.
- Teardown mọi AWS resource và kiểm tra billing sau đó.

## Bằng chứng cần lưu
- Workflow runs cho PR pass/fail, publish image và deploy thành công/thất bại.
- Sơ đồ kiến trúc và release digest.
- Checklist quyền IAM/OIDC đã redact, runbook deploy/rollback/incident/teardown.
- Nhật ký xác nhận secret không xuất hiện trong source, image, log, artifact/cache.

## Tự đánh giá

Chấm mỗi hàng: **0** chưa tự làm; **1** làm theo hướng dẫn; **2** tự dựng lại và giải thích được.

| Năng lực | Điểm |
|---|---|
| Linux users, permissions, process, systemd, logs, network | 0–2 |
| Docker layers, multi stage, non-root, health, registry/digest | 0–2 |
| Kubernetes objects, probes, resources, debug, rollback | 0–2 |
| GitHub Actions triggers, jobs, artifacts, permissions, environments | 0–2 |
| AWS IAM/OIDC, EC2, VPC/security groups, SSM, cost/teardown | 0–2 |
| Secrets lifecycle, least privilege, rotation và leak response | 0–2 |
| CI/CD promotion, health gate, rollback, runbooks | 0–2 |

Mục tiêu là đạt 2 cho từng năng lực. Quay lại bài liên quan nếu chưa tự giải thích được. Kết quả là nền tảng thực hành vững cho sandbox; production thực tế còn cần HA, backup/restore, monitoring/alert, TLS, patching, incident response và review kiến trúc.
