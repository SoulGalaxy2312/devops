# Công cụ local

## Có sẵn trên máy hiện tại
- Temurin OpenJDK **17.0.20.1** (macOS 12.7.4, x86_64).
- Apache Maven **3.9.11**.
- Git repository đã có source app.

Spring Boot không phải CLI cần cài toàn máy; Maven lấy phiên bản 3.5.16 đã khai báo trong `pom.xml`.

## Cần cài cho các chặng
- Docker Desktop cho Mac Intel (hoặc Podman tương thích Docker CLI) để build/run container.
- `kubectl` và `kind` để chạy Kubernetes local trong Docker.
- AWS CLI v2 ở chặng AWS; `gh` tùy chọn để thao tác GitHub bằng terminal.
- IDE/editor tùy chọn (IntelliJ IDEA Community hoặc VS Code), `curl` đã có trên macOS.

Xác nhận:

```sh
java -version
mvn -version
git --version
docker version
kubectl version --client
kind version
aws --version
gh --version
```

Docker/Kubernetes/AWS CLI chỉ cần cài khi tới bài tương ứng. CI trên GitHub-hosted runner không yêu cầu máy local chạy liên tục. Local đủ để học Linux qua container/VM, Docker và Kubernetes; EC2 là phần cloud cuối lộ trình.
