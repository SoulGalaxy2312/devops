# 1. Kiến thức cần nắm

## Nền tảng hệ điều hành và mạng
- Linux shell: filesystem, quyền user/group, process, signal, service, log, environment variable, exit code, pipes và SSH.
- TCP/IP, DNS, port, HTTP/HTTPS, TLS certificate, reverse proxy, load balancer, firewall và NAT.
- Đọc log, debug kết nối bằng `curl`, `ss`/`lsof`, `dig` và kiểm tra health endpoint.

## Git và quy trình làm việc
- Commit nhỏ, branch, merge/rebase, tag, release và semantic version.
- Pull request, review, branch protection, required status checks, CODEOWNERS.
- Giải quyết conflict, revert, changelog và quản lý version artifact.

## Java, Spring Boot và build
- JDK/JVM, classpath, heap, GC căn bản; Java 21 LTS là baseline repo.
- Spring dependency injection, configuration theo profile, REST, validation, exception handling.
- Maven lifecycle (`validate`, `compile`, `test`, `package`, `verify`), dependency tree, plugin và repository.
- Unit test, integration test, test coverage, test data; phân biệt kiểm thử trong process với kiểm thử qua HTTP.
- Externalized config: biến môi trường, secrets, cấu hình theo môi trường; không commit secrets.

## Container
- Image layer, registry, tag bất biến, Dockerfile, build context, `.dockerignore`, cache.
- Container lifecycle, port mapping, volume, network, resource limit, health check.
- Chạy bằng non-root, image tối thiểu, pin image theo digest khi tăng độ nghiêm ngặt, scan CVE, SBOM và ký image.
- Docker Compose cho app + database/cache; hiểu dữ liệu có state khác với container ephemeral.

## CI với GitHub Actions
- Workflow/event, job/step, runner, `needs`, matrix, artifact, cache và concurrency.
- Trigger theo push, pull request, tag; environments và required checks.
- `GITHUB_TOKEN`, `permissions` tối thiểu, secrets, OIDC; không đưa secret vào log hoặc artifact.
- Pin action theo SHA cho chuỗi cung ứng nghiêm ngặt; cập nhật action định kỳ.
- Tách CI không cần quyền deploy khỏi job deploy có environment approval.

## Chất lượng và bảo mật
- Static analysis, formatting, dependency vulnerability scan, secret scan, container scan.
- SAST/DAST và giới hạn của mỗi loại; threat modeling mức cơ bản.
- Nguyên tắc least privilege, quản lý secret, vá dependency/base image, audit trail.
- Quy tắc fail pipeline theo mức độ, xử lý false positive có chủ đích.

## CD và vận hành production
- Artifact promotion: build một lần, cùng image digest đi qua các môi trường.
- Dev/staging/prod, cấu hình tách biệt, database migration tương thích ngược.
- Rolling, blue/green, canary; readiness/liveness, graceful shutdown và rollback.
- Backup/restore, RPO/RTO, disaster recovery; deployment không đồng nghĩa backup.
- Logs, metrics, traces, dashboard, alert, SLI/SLO và xử lý incident.
- Capacity/resource requests, autoscaling, rate limit và chi phí vận hành.

## Hạ tầng và cấu hình
- Infrastructure as Code (Terraform/OpenTofu), state, plan/apply, drift và secrets backend.
- Linux host, systemd/reverse proxy/TLS khi deploy VM; Kubernetes chỉ sau khi hiểu container và networking.
- DNS/domain/IP là yêu cầu khi public service, không cần cho sandbox localhost.

## Lộ trình thực hành đề xuất
1. Sửa endpoint và test; chạy Maven local.
2. Push repo lên GitHub, quan sát CI và artifact.
3. Thêm format/lint, coverage và dependency/secret scan.
4. Tạo Docker image local, chạy container và kiểm tra health.
5. Thêm image build/push vào GHCR; dùng tag theo commit SHA, quyền package tối thiểu.
6. Thêm staging bằng Docker Compose trên local hoặc môi trường miễn phí có giới hạn; kiểm tra smoke test.
7. Thêm approval/environment, rollback và quy trình release; giữ production deploy giả lập nếu không có hạ tầng.

Production-ready là thuộc tính của toàn bộ hệ thống và vận hành, không phải chỉ một YAML workflow. Repo hiện là nền tảng học tập, chưa phải cấu hình triển khai production hoàn chỉnh.
