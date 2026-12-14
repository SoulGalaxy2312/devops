# Kiến thức cần nắm

## 1. Git và ứng dụng
- Git: working tree/index/commit, branch, merge, tag, pull request, revert, `.gitignore`.
- Java/JVM: JDK/JRE, process, heap cơ bản, biến môi trường và exit code.
- Spring Boot: REST, dependency injection, cấu hình ngoài source, Actuator, graceful shutdown.
- Maven: lifecycle `test`, `package`, `verify`; dependency/plugin, JAR executable.
- Testing: unit/integration/smoke test; kiểm tra API và health endpoint.

## 2. Linux
- Filesystem, đường dẫn, mount, user/group, quyền, ownership, `sudo` và nguyên tắc không chạy app bằng root.
- Shell: biến, pipe, redirect, quoting, script exit code, cron/systemd.
- Process/signals: PID, `SIGTERM`/`SIGKILL`, port, file descriptor, memory/disk.
- Log: stdout/stderr, journald, log rotation, timestamp và cách tìm lỗi.
- Networking: IP, DNS, route, TCP, port, HTTP, TLS, firewall, reverse proxy.
- SSH: key pair, `known_hosts`, `authorized_keys`, quyền file private key; không chia sẻ key.

## 3. Docker
- Image, layer, container, registry, tag và digest.
- Dockerfile, build context, `.dockerignore`, cache, multi stage build.
- Port mapping, network, volume, environment variable và container lifecycle.
- Chạy non-root, image base, cập nhật CVE, image nhỏ và reproducible build.
- Logs, healthcheck, resource limits, signal handling và graceful shutdown.
- Docker Compose cho môi trường nhiều service; phân biệt dữ liệu ephemeral và persistent.

## 4. Kubernetes local
- Cluster, node, namespace, pod, Deployment, ReplicaSet, Service, Ingress.
- Desired state/reconciliation, labels/selectors, manifest YAML và `kubectl`.
- ConfigMap/Secret, requests/limits, probes, rollout/rollback.
- Storage, networking, service discovery, logs/events và debug CrashLoop/ImagePullBackOff.
- Kustomize/Helm khi đã hiểu manifest cơ bản.
- Kind/minikube local mô phỏng Kubernetes; EC2 đơn lẻ không nên được hiểu là managed Kubernetes.

## 5. GitHub Actions CI/CD
- Workflow, event, job, step, runner, artifact, cache, `needs`, concurrency.
- Trigger pull request/push/tag/manual; branch protection và required checks.
- Permissions tối thiểu cho `GITHUB_TOKEN`; secrets/environment protection; không in secret vào log.
- CI test/build một lần; image tag theo commit SHA và ưu tiên promotion cùng digest.
- Action pinning/version update, dependency/secret/image scan, SBOM/provenance.
- CD staging, approval, health check, rollback, deploy log và xử lý lỗi.

## 6. AWS EC2 và vận hành
- Region/AZ, VPC, subnet, route table, Internet Gateway, public IP, Security Group.
- EC2/AMI/instance type/EBS, IAM user/role/policy, STS và least privilege.
- SSH hoặc Systems Manager; GitHub OIDC để cấp credential AWS ngắn hạn cho workflow.
- Billing/credits/free-tier eligibility, budget alerts, region và teardown.
- Artifact registry (ví dụ GHCR), pull image trên EC2, systemd hoặc Compose, reverse proxy/TLS.
- Observability: log, health, metrics cơ bản; backup, rollback, RTO/RPO và giới hạn của single instance.

## Tiêu chí hoàn tất lộ trình
- Có thể dựng app từ source trên máy mới bằng hướng dẫn rõ ràng.
- Có thể build image nhiều stage, chạy non-root và kiểm tra health.
- Có thể triển khai app lên Kubernetes local, debug lỗi và rollback.
- Pull request tự chạy test; release workflow build/publish artifact và deploy lên EC2 sandbox có kiểm soát.
- Có runbook deploy/rollback/teardown và không để credential dài hạn trong repository.
