# Lộ trình DevOps: Linux → Docker → Kubernetes → CI/CD lên EC2

Mục tiêu là tự build, kiểm thử, đóng gói và deploy ứng dụng Spring Boot hiện có lên một EC2 sandbox bằng GitHub Actions. App dùng Java 17, Spring Boot 3.5.16, Maven và Actuator. `/api/hello` là API mẫu; `/actuator/health`, `/actuator/health/liveness`, `/actuator/health/readiness` dùng để kiểm tra trạng thái.

## Nguyên tắc học

- Làm theo thứ tự trong [learning-path.md](learning-path.md) và hoàn thành bài tập tương ứng trước khi chuyển phần.
- Mỗi thay đổi nên nằm trong Git commit nhỏ; ghi lệnh đã chạy, output quan trọng và lỗi đã xử lý vào `exercises/NOTES.md`.
- Làm Linux, Docker, Kubernetes và CI trên máy local/GitHub trước. Chỉ tạo EC2 ở giai đoạn cuối.
- “Production-ready” là mục tiêu học tập: pipeline cần quyền tối thiểu, artifact bất biến, kiểm tra sau deploy, rollback, logging và quản lý secrets. Một EC2 đơn lẻ vẫn không phải hạ tầng production có HA.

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
