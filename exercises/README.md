# Lộ trình thực hành DevOps

Mục tiêu cuối: từ source Spring Boot hiện tại, tự kiểm thử và đóng gói bằng Docker, hiểu cách chạy trên Kubernetes local, rồi xây GitHub Actions CI/CD để phát hành lên một EC2 sandbox. Bạn cũng sẽ thực hành secrets cho local, Kubernetes, GitHub Actions và AWS.

Lộ trình hướng tới một **nền tảng vững** và một project portfolio chạy được. Hoàn thành bài tập không thay thế kinh nghiệm vận hành production thực tế; EC2 đơn không có HA. Các bài 01–06 chạy local/GitHub; bài 07–10 có thể tạo tài nguyên AWS và cần kiểm tra chi phí trước.

## Roadmap

| Giai đoạn | Bài tập | Năng lực sau giai đoạn |
|---|---|---|
| Linux | [01 Linux CLI và troubleshooting](01-linux-cli.md), [02 systemd service](02-linux-service.md) | quản lý user/process/permissions/log/network; chạy app và rollback trên Linux |
| Docker | [03 Multi stage image](03-docker-multistage.md) | build image nhỏ, non-root, healthcheck, hiểu image/tag/digest |
| Kubernetes | [04 Kubernetes local](04-kubernetes-local.md) | deploy bằng manifest, probes/resources, debug và rollback trên kind |
| CI | [05 GitHub Actions CI](05-github-actions-ci.md) | pull request tự test/build, artifact, permissions và runner |
| Registry | [06 Publish image](06-image-publish.md) | publish image lên GHCR bằng commit SHA/digest, scan và SBOM |
| AWS | [07 EC2 sandbox](07-ec2-sandbox.md) | IAM/network/EC2, deploy thủ công, kiểm tra chi phí và teardown |
| Secrets | [08 Secret management](08-secret-management.md) | secrets local/Kubernetes/GitHub/AWS, IAM access, rotation và không leak |
| CD | [09 CD GitHub Actions → EC2](09-cd-to-ec2.md) | OIDC, deploy có kiểm soát, smoke test, rollback |
| Capstone | [10 End-to-end và incident drills](10-capstone.md) | hoàn chỉnh pipeline, diễn tập lỗi, runbook và tự đánh giá |

## Cách học

1. Làm theo thứ tự; đừng tạo AWS resource trước bài 07.
2. Ở mỗi bài, tự chạy lệnh trước, sau đó cố tình tạo lỗi và debug theo logs/events.
3. Commit kết quả theo bài; ghi lại commands, lỗi, nguyên nhân và cách sửa trong [NOTES.md](NOTES.md). Không ghi secret hoặc AWS account ID.
4. Mỗi bài cần đạt toàn bộ checklist “Hoàn thành khi”. Nếu chưa giải thích được vì sao giải pháp hoạt động, lặp lại bài bằng cách dựng lại từ đầu.
5. Cuối cùng dùng capstone để kiểm tra toàn luồng từ PR đến EC2 và teardown.

## Kết quả cuối kỳ

- Có thể giải thích và xử lý Linux user/process/permissions/systemd/log/network cơ bản.
- Có Docker multi stage image chạy non-root; hiểu health, layers, volumes, tags và digests.
- Có thể triển khai/debug/rollback app trên Kubernetes local; hiểu giới hạn so với cluster production.
- Có GitHub Actions CI trên PR và CD có điều kiện; build một artifact/image rồi promote cùng digest.
- Có thể phân biệt GitHub Actions secrets, OIDC credentials, EC2 instance role, Parameter Store/Secrets Manager và Kubernetes Secret; biết giới hạn từng cơ chế.
- Có runbook deploy/rollback/incident/teardown và không để credentials trong source, image, log hoặc artifact.

## AWS cost gate

Trước bài 07–10, đọc [AWS cost and safety](../docs/aws-cost-and-safety.md), kiểm tra credit/eligibility/giá trong account và region, bật budget alerts, rồi xác định cách teardown. Free Tier/credits có giới hạn và điều kiện; alert không phải hard spending cap. Xóa tài nguyên sau lab và kiểm tra billing sau đó.
