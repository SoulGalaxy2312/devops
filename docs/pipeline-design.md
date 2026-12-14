# Thiết kế pipeline mục tiêu

Đây là blueprint để học và triển khai dần, chưa được tạo trong repository. Không cần viết workflow trước khi hiểu từng bước.

```mermaid
flowchart TD
    A[Pull request / push] --> B[Checkout đúng commit]
    B --> C[Setup Java 17 và Maven cache]
    C --> D[mvn verify]
    D --> E[Quality checks và security scans]
    E --> F{CI pass?}
    F -- Không --> G[Fail status check]
    F -- Có --> H{Là release được chọn?}
    H -- Không --> I[Upload test report / JAR artifact]
    H -- Có --> J[Build Docker image một lần]
    J --> K[Scan image và tạo SBOM]
    K --> L[Publish image bất biến lên GHCR]
    L --> M[GitHub Actions lấy AWS credentials qua OIDC]
    M --> N[EC2 pull đúng image digest]
    N --> O[Restart app qua systemd hoặc Compose]
    O --> P[Readiness check: /actuator/health/readiness]
    P --> Q{Health check pass?}
    Q -- Có --> R[Smoke test: /api/hello]
    R --> S[Đánh dấu deploy thành công]
    Q -- Không --> T[Rollback image digest trước]
    T --> U[Đánh dấu job thất bại và ghi log]
```

Pull request chỉ cần chạy CI. Nhánh release/deploy được bảo vệ bằng environment và chỉ tiếp tục khi CI pass. Deploy dùng đúng image digest đã publish để biết chính xác phiên bản đang chạy.

## Stage CI
1. Trigger pull request/push; token chỉ có `contents: read` nếu đủ.
2. Checkout đúng commit; setup Java 17 và cache Maven.
3. `mvn --batch-mode verify`; upload test reports khi cần.
4. Bổ sung formatter/static analysis, dependency và secret scan.
5. Build executable JAR và Docker image một lần; nhận diện bằng commit SHA/digest.
6. Scan image; tùy mức độ học thêm SBOM và signing/attestation.

## Stage release/deploy
7. Publish image lên registry (ví dụ GHCR) với quyền package giới hạn.
8. Chỉ deploy tag/release/dispatch đã chọn; staging environment và concurrency ngăn deploy chồng nhau.
9. GitHub Actions lấy AWS credential tạm bằng OIDC AssumeRole; trust policy giới hạn repository, branch/tag và environment. Tránh AWS access key dài hạn trong GitHub Secrets.
10. Kết nối EC2 qua SSM hoặc một transport được bảo vệ; EC2 pull đúng image digest và restart qua systemd/Compose.
11. Chờ readiness `/actuator/health/readiness`, chạy smoke test `/api/hello`.
12. Nếu health check fail: giữ job thất bại, quay lại image digest trước, ghi log và cung cấp runbook.

## Giải thích các bước trong sơ đồ

### 1. “Là release được chọn?”

Không phải mọi lần push đều nên deploy. CI thường chạy cho mỗi pull request và push để phát hiện lỗi sớm; deploy chỉ chạy khi có dấu hiệu phát hành mà mình đã chọn. Ví dụ:

- Push một Git tag theo quy ước như `v1.2.0`.
- Merge vào branch `main` để deploy staging.
- Bấm chạy workflow thủ công (`workflow_dispatch`) và chọn version.

Điều kiện này được viết trong trigger/`if` của workflow. Môi trường GitHub `staging`/`production` có thể giới hạn branch/tag được phép deploy và yêu cầu approval. Khi học, nên bắt đầu với deploy thủ công hoặc tag; tránh tự deploy production trên mọi pull request.

### 2. “Scan image và tạo SBOM”

**Image scan** kiểm tra các thành phần trong container, như OS packages và thư viện ứng dụng, để tìm CVE/lỗ hổng đã biết, cấu hình rủi ro hoặc secret vô tình bị đóng gói. Kết quả cần được đánh giá theo mức độ và policy; scanner không chứng minh image an toàn tuyệt đối.

**SBOM** (Software Bill of Materials) là danh sách máy có thể đọc được về các thành phần/phụ thuộc được đưa vào image. Nó giúp biết image chứa thư viện nào và xác định image bị ảnh hưởng khi có lỗ hổng mới. Lưu SBOM cùng release/image để truy vết. Việc tạo SBOM không tự sửa lỗ hổng.

### 3. “Publish image bất biến lên GHCR”

**GHCR** là GitHub Container Registry, nơi lưu Docker/OCI image để máy khác tải về. Workflow build image rồi push lên GHCR; EC2 sau đó pull image này thay vì tự build từ source.

Tag như `latest` hoặc `v1.2.0` là tên dễ đọc nhưng có thể được cập nhật để trỏ sang image khác. Vì vậy tag không tự nó đảm bảo tính bất biến. Hãy gắn thêm commit SHA, ví dụ `ghcr.io/owner/devops-demo:9f3a2c1`, và sau khi push ghi lại **digest** dạng `sha256:...`. Digest định danh nội dung image; deploy bằng digest (`ghcr.io/owner/devops-demo@sha256:...`) để chắc chắn staging/EC2 chạy đúng artifact đã build và scan. Không rebuild image riêng cho từng môi trường.

### 4. “GitHub Actions lấy AWS credentials qua OIDC”

OIDC cho phép workflow chứng minh danh tính với AWS mà không lưu AWS access key dài hạn trong GitHub Secrets:

1. Workflow được cấp quyền `id-token: write` và yêu cầu GitHub phát hành một OIDC token ngắn hạn cho job.
2. AWS IAM có OIDC identity provider cho GitHub và một role có trust policy kiểm tra token: đúng GitHub organization/repository, branch hoặc tag, và có thể giới hạn đúng GitHub Environment.
3. Workflow dùng AWS STS `AssumeRoleWithWebIdentity` để đổi token lấy AWS credentials tạm thời.
4. Chỉ các job được phép assume role mới thực hiện được hành động AWS đã cấp trong IAM policy, ví dụ gọi SSM để chạy deploy command.

Tách quyền CI khỏi quyền deploy: job kiểm thử pull request không cần quyền AWS. Trust policy và IAM policy phải giới hạn tối thiểu. OIDC chỉ xác thực workflow với AWS API; nó không tự tạo SSH connection đến EC2. Nếu dùng SSH cần thiết kế riêng, hoặc chọn SSM để chạy lệnh trên instance.

## Lộ trình tăng độ an toàn
- Bắt đầu: CI test + build artifact.
- Kế tiếp: local multi stage image và chạy container.
- Sau đó: GitHub build/publish image GHCR; không deploy tự động.
- Cuối cùng: deploy sandbox EC2 thủ công có kiểm soát, rồi mới tự động hóa bằng OIDC.
- Production thực tế còn cần HA, backup, TLS/domain, patching, monitoring/alert, secret store, access control, disaster recovery và review chi phí. Một EC2 đơn không đạt HA.
