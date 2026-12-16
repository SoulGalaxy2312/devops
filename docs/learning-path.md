# Lộ trình CI/CD cho backend Java

Mục tiêu là tự viết pipeline GitHub Actions để kiểm thử ứng dụng Spring Boot, phát hành container image và triển khai lên EC2 sandbox.

| Thứ tự | Bài | Kết quả cần đạt |
| --- | --- | --- |
| Đã hoàn thành | [01 · Linux CLI](../exercises/01-linux-cli.md) | Nắm các lệnh cơ bản, tiến trình và log. |
| Tiếp theo | [03 · Docker](../exercises/03-docker-multistage.md) | Hiểu Dockerfile nhiều stage, image, container, port, biến môi trường và readiness. |
| 2 | [04 · Kubernetes](../exercises/04-kubernetes-local.md) | Đọc được manifest Deployment và Service. Hiểu Pod, probe, rollout và rollback. |
| 3 | [05 · GitHub Actions CI](../exercises/05-github-actions-ci.md) | PR và push chạy `mvn --batch-mode verify`. Tự đọc log khi test fail và phân biệt cache với artifact. |
| 4 | [06 · Publish image](../exercises/06-image-publish.md) | Phát hành image đã kiểm thử lên GHCR và truy ra bản build theo commit hoặc digest. |
| 5 | [07 · EC2 sandbox](../exercises/07-ec2-sandbox.md) | Chạy thử image thủ công trên EC2 và kiểm tra readiness trước khi tự động hóa. |
| 6 | [08 · Secrets](../exercises/08-secret-management.md) | Tập trung vào GitHub Actions, cấu hình runtime và quyền truy cập AWS phục vụ deploy. |
| 7 | [09 · CD lên EC2](../exercises/09-cd-to-ec2.md) | Deploy đúng image đã phát hành, kiểm tra readiness và thử rollback. |
| Tổng kết | [10 · Capstone](../exercises/10-capstone.md) | Thực hành toàn luồng từ PR đến deploy, xử lý lỗi và dọn tài nguyên. |

## Phạm vi thực hành trên Mac

Ở bài 03, ưu tiên build và chạy một container. Nếu Docker local quá chậm, có thể thực hành build và kiểm tra image trên runner Linux của GitHub khi làm bài 05–06.

Ở bài 04, trước mắt hãy đọc manifest và giải thích luồng từ Service đến Pod, readiness ảnh hưởng thế nào đến việc nhận request, và Deployment rollout ra sao. Có thể để phần chạy cluster local sang sau. Bài 09 triển khai lên EC2, nên bạn có thể thực hiện bài này mà chưa dựng cluster Kubernetes.

[Bài 02 · systemd](../exercises/02-linux-service.md) có thể học khi cần quản lý service trực tiếp trên Linux. Trước khi tạo EC2, đọc [AWS cost and safety](aws-cost-and-safety.md) và chuẩn bị cách dọn tài nguyên sau lab.
