# 08 — Quản lý secrets theo từng môi trường

**Điều kiện đầu vào:** hoàn thành bài 01–07. Dùng secret giả; không dùng mật khẩu cá nhân hay credential thật trong bài tập.

## A. Local và Git
1. Tạo `.env` local với giá trị giả; thêm vào `.gitignore`; tạo `.env.example` chỉ có tên biến và placeholder.
2. Dùng `git status` và `git check-ignore` xác nhận `.env` không được Git theo dõi.
3. Chứng minh xóa secret khỏi file không xóa nó khỏi Git history. Nếu vô tình commit secret, quy trình là revoke/rotate trước, sau đó dọn history.
4. Không `echo` secret vào terminal/log và không ghi vào `NOTES.md`.

## B. Docker và Kubernetes
1. Giải thích vì sao Docker `ARG`, `ENV`, Dockerfile layer và build log không phải secret store; không đưa credential vào image.
2. Thử BuildKit secret mount với secret giả dùng trong build; xác nhận nó không nằm trong layer cuối.
3. Tạo Kubernetes Secret giả trong namespace lab, dùng qua env hoặc volume; tìm hiểu RBAC ai có thể đọc.
4. Xóa object/namespace sau bài. Ghi rõ Kubernetes Secret mặc định không đồng nghĩa encryption at rest.

## C. GitHub Actions
1. Tạo environment `staging`; đặt một secret giả ở environment scope và chỉ job deploy mới được truy cập.
2. Thêm workflow chạy từ pull request fork và xác nhận workflow không có secret/deploy permissions.
3. Không in secret, không upload secret vào artifact/cache; masking log không thay thế kiểm soát quyền.
4. Tạo OIDC demo ở bài 09 thay cho AWS access key dài hạn. Cấp `id-token: write` riêng deploy job.
5. Thực hành rotate giá trị giả và xác nhận workflow dùng giá trị mới.

## D. AWS secrets cho app trên EC2
1. So sánh Parameter Store `SecureString` (KMS encryption) với Secrets Manager (dịch vụ chuyên cho secret, có rotation/replication và chi phí riêng). Kiểm tra giá/điều kiện trước khi tạo.
2. Lưu secret giả; gắn EC2 instance role chỉ đọc đúng ARN/parameter cần thiết.
3. Từ EC2 lấy secret bằng AWS CLI/SDK dùng role credentials, không cài access key trên máy.
4. Xác minh role bị từ chối khi đọc secret khác; đây là kiểm tra least privilege.
5. Truyền secret vào service mà không ghi ra image, command line, journal hay shell history; rotate và restart app.
6. Thu hồi quyền/xóa secret và kiểm tra teardown.

## Hoàn thành khi
- Vẽ và giải thích được luồng: developer/local → GitHub Environment/OIDC → IAM role → EC2 instance role → app secret.
- Phân biệt config thường, secret, OIDC token, AWS temporary credentials và static access key.
- Biết nơi nào được phép đọc secret, cách rotate/revoke, và cách phản ứng nếu secret bị lộ.
- Không có secret trong Git, image, log, artifact, cache hoặc notes.

Tham khảo: [GitHub OIDC với AWS](https://docs.github.com/en/actions/how-tos/secure-your-work/security-harden-deployments/oidc-in-aws), [AWS Parameter Store](https://docs.aws.amazon.com/systems-manager/latest/userguide/what-is-a-parameter.html). Các dịch vụ AWS có thể phát sinh phí.
