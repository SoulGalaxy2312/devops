# 2. Cài đặt trên máy local

## Bắt buộc
- **Git**: clone, branch, commit và đẩy code lên GitHub.
- **JDK 21**: build và chạy app. Chọn Temurin hoặc OpenJDK; đặt `JAVA_HOME` và xác nhận `java -version`.
- **Maven 3.9+**: hiện repo dùng lệnh `mvn`. Có thể cài Maven hoặc bổ sung Maven Wrapper (`./mvnw`) để ghim phiên bản build.
- **IDE/editor**: IntelliJ IDEA Community, VS Code với Extension Pack for Java, hoặc editor bạn quen.
- **HTTP client**: `curl` có sẵn trên macOS/Linux; Postman/Insomnia tùy chọn.

## Nên cài cho pipeline thực hành
- **Docker Desktop** trên macOS/Windows, hoặc Docker Engine trên Linux: build và chạy container cục bộ. Cần chấp nhận điều khoản Docker Desktop; lựa chọn khác là Podman.
- **GitHub account**: workflow GitHub-hosted chạy trên dịch vụ GitHub, không cần máy local bật liên tục. Gói miễn phí có quota/phạm vi sử dụng thay đổi theo thời điểm; xem trang billing trước khi dùng nhiều runner hoặc lưu artifact lâu.
- **GitHub CLI (`gh`)** tùy chọn: quản lý repo/workflow từ terminal.
- **YAML support** trong editor, `jq` tùy chọn để đọc JSON.

## Tùy chọn khi mở rộng demo
- Docker Compose để chạy app cùng PostgreSQL; Testcontainers để test tích hợp với dependency thật.
- `act` để thử một phần workflow Actions trên Docker local; mức tương thích với GitHub-hosted runner không tuyệt đối.
- Trivy hoặc công cụ tương tự để scan image; k6 để load test.
- Terraform/OpenTofu chỉ khi học provision hạ tầng; sandbox local không bắt buộc.

## Không cần mua cho sandbox
- Domain, public IP, VM, Kubernetes cluster hoặc registry trả phí.
- Có thể dùng `localhost` và Docker local; GitHub Actions chạy CI từ GitHub. Muốn luyện push image, GHCR có thể dùng quyền GitHub phù hợp, nhưng hãy kiểm tra giới hạn hiện hành.

## Kiểm tra cài đặt

```sh
git --version
java -version
mvn -version
docker version
docker compose version
```

`docker` không bắt buộc để chạy app Java trực tiếp. Docker CLI cần Docker daemon đang chạy.
