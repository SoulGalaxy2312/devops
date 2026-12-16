# Lộ trình CI/CD cho backend Java

Mục tiêu là tự build, kiểm thử và phát hành ứng dụng Spring Boot bằng GitHub Actions. App dùng Java 17, Maven và Actuator. `/api/hello` là API mẫu và `/actuator/health/readiness` dùng để kiểm tra app sẵn sàng nhận request.

**Bài 01 đã hoàn thành.** Tiếp theo là [bài 03 · Docker](../exercises/03-docker-multistage.md), sau đó học Kubernetes cơ bản trước khi viết CI. Xem [lộ trình học](learning-path.md) để theo các bước từ CI đến CD lên EC2.

## Chạy app hiện tại

Yêu cầu JDK 17 và Maven:

```sh
mvn verify
mvn spring-boot:run
curl http://localhost:8080/api/hello
curl http://localhost:8080/actuator/health
curl http://localhost:8080/actuator/health/liveness
curl http://localhost:8080/actuator/health/readiness
```

Có thể đổi port và thông tin môi trường bằng `SERVER_PORT` và `APP_ENVIRONMENT`. Ví dụ:

```sh
SERVER_PORT=9090 APP_ENVIRONMENT=dev mvn spring-boot:run
```

## Các tài liệu

- [Learning path](learning-path.md): kiến thức theo chủ đề và thứ tự học.
- [Local setup](local-setup.md): công cụ cài trên máy và lựa chọn sandbox.
- [Pipeline design](pipeline-design.md): các stage CI/CD và kiến trúc deploy EC2.
- [AWS cost and safety](aws-cost-and-safety.md): chuẩn bị và dọn tài nguyên AWS.
- [Exercises](../exercises/README.md): bài tập thực hành theo từng chặng.
