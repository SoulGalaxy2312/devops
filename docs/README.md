# Lộ trình học DevOps với Spring Boot và GitHub Actions

Repo này là sandbox học tập: ứng dụng Spring Boot, kiểm thử tự động và workflow CI chạy trên GitHub-hosted runner. Chạy pipeline thật cần có repo GitHub; không cần VM, domain hay IP public. Local chỉ cần chạy ứng dụng/container và mô phỏng các bước triển khai.

## Bắt đầu nhanh

Yêu cầu JDK 21 và Maven (hoặc dùng Maven Wrapper nếu bổ sung sau):

```sh
mvn verify
mvn spring-boot:run
curl http://localhost:8080/api/hello
curl http://localhost:8080/actuator/health
mvn package
docker build -t devops-demo:local .
docker run --rm -p 8080:8080 devops-demo:local
```

GitHub Actions chạy `mvn verify` cho push và pull request. Workflow hiện chỉ làm CI; build image và deploy là các giai đoạn học tiếp theo. `docs/LEARNING_PATH.md` có kiến thức cần nắm, `docs/LOCAL_SETUP.md` có cài đặt, và `docs/PIPELINE_STAGES.md` giải thích các stage.
