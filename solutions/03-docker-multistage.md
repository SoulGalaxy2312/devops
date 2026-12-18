# 03. Docker multi-stage build

## Mục 1 — Build executable JAR

Đặt `Dockerfile` ở thư mục gốc, cạnh `pom.xml`.

```dockerfile
# Build executable JAR
FROM maven:3-eclipse-temurin-17 AS build
WORKDIR /app

COPY pom.xml ./
COPY src ./src

RUN mvn --batch-mode verify
```

Image Maven có sẵn Eclipse Temurin JDK 17. Maven chạy ở chế độ không tương tác, chạy kiểm thử và đóng gói ứng dụng. Plugin Spring Boot đã khai báo trong `pom.xml` đóng gói lại JAR để có thể chạy bằng `java -jar`.

Chạy lệnh sau từ thư mục gốc để build stage `build`.

```bash
docker build --target build -t devops-demo:build .
```

JAR nằm ở `/app/target/devops-demo-0.0.1-SNAPSHOT.jar` trong image.

### Lệnh `docker build`

- `docker build` tạo image từ `Dockerfile`.
- `--target build` chọn stage được đặt tên bằng `AS build`. Khi thêm stage runtime ở mục 2, lệnh này vẫn xuất image của stage `build`.
- `-t devops-demo:build` đặt tên image là `devops-demo` và tag là `build`. Tag trùng tên stage trong ví dụ này do mình chọn.
- `.` dùng thư mục hiện tại làm build context. Khi chạy từ thư mục gốc, Docker có thể lấy `pom.xml` và `src/` cho các lệnh `COPY`.

## Mục 2 — Chạy JAR trong stage runtime

Thêm đoạn sau vào cuối `Dockerfile`.

```dockerfile
# Run the application with JRE 17
FROM eclipse-temurin:17-jre AS runtime
WORKDIR /app

COPY --from=build /app/target/devops-demo-0.0.1-SNAPSHOT.jar app.jar

USER 10001:10001
ENTRYPOINT ["java", "-jar", "/app/app.jar"]
```

- `FROM eclipse-temurin:17-jre` dùng JRE 17. Docker chọn biến thể của image theo kiến trúc của nền tảng build.
- `COPY --from=build` lấy riêng executable JAR từ stage build và đặt tại `/app/app.jar`.
- `USER 10001:10001` chạy ứng dụng với UID và GID đều là 10001.
- `ENTRYPOINT` chạy JAR khi container khởi động.

```bash
docker build --target runtime -t devops-demo:runtime .
```

`--target runtime` chọn stage dùng làm image đầu ra. Vì `COPY --from=build` tạo quan hệ phụ thuộc, Docker thực hiện các bước sau khi build.

1. Chạy stage `build` để tạo JAR hoặc dùng kết quả đã có trong cache.
2. Copy JAR từ `/app/target/devops-demo-0.0.1-SNAPSHOT.jar` của stage `build` sang `/app/app.jar` của stage `runtime`. Đích `app.jar` được tính theo `WORKDIR /app`.
3. Xuất image từ stage `runtime` với tag `devops-demo:runtime`.

Bạn có thể chạy thẳng `--target runtime` vì Docker tự xử lý stage `build`.

## Mục 3 — Giảm build context và cache dependency

Tạo `.dockerignore` ở thư mục gốc để loại metadata Git, kết quả build Maven trên máy và cấu hình IDE khỏi build context.

```dockerignore
.git
target
.idea
.vscode
*.iml
.project
.classpath
.settings
```

Khi chạy `docker build --target runtime -t devops-demo:runtime .`, Docker thực hiện các bước sau.

1. Chuẩn bị build context từ thư mục hiện tại (`.`) và áp dụng `.dockerignore` để lọc file trên máy. Việc này giảm lượng dữ liệu đưa vào quá trình build image.
2. Xử lý stage `build`, nơi Maven tạo JAR trong `/app/target/`. Đây là thư mục do Maven tạo trong stage.
3. Xử lý stage `runtime`, dùng `COPY --from=build` để copy riêng JAR sang `/app/app.jar` rồi xuất image cuối.

Trong Dockerfile này, `.dockerignore` chỉ ảnh hưởng đến build context ở bước 1. Image runtime nhận cùng một JAR ở bước 3 nên kích thước image không đổi.

Trong stage `build`, copy `pom.xml` và tải dependency trước khi copy mã nguồn.

```dockerfile
COPY pom.xml ./
RUN mvn --batch-mode dependency:go-offline

COPY src ./src
RUN mvn --batch-mode verify
```

Nếu cache của lần build trước vẫn còn và bạn chỉ sửa `src/`, Docker có thể dùng lại hai layer riêng:

1. `COPY pom.xml ./` dùng lại layer đã có `pom.xml` trong `/app/`.
2. `RUN mvn … dependency:go-offline` dùng lại layer đã chứa dependency và plugin tải ở lần trước.

Docker chạy lại từ `COPY src ./src` rồi dùng `verify` để tạo JAR từ mã nguồn mới. Khi sửa `pom.xml`, Docker chạy lại bước tải dependency theo cấu hình mới.

`verify` vẫn có thể tải thêm dependency mà plugin chỉ xác định khi chạy, chẳng hạn thư viện phục vụ kiểm thử.

## Mục 4 — Chạy container và gọi API

```bash
docker build --target runtime -t devops-demo:runtime .
docker run -d --name devops-demo-lab \
  -p 127.0.0.1:8080:8080 \
  -e APP_ENVIRONMENT=docker-lab \
  devops-demo:runtime
```

`-d` chạy container ở chế độ nền. `-p 127.0.0.1:8080:8080` ánh xạ cổng 8080 trên máy sang cổng 8080 trong container và giới hạn truy cập ở máy local. `-e` truyền biến môi trường khi tạo container.

Khi ứng dụng khởi động xong, gọi API và các endpoint health.

```bash
curl -fsS http://127.0.0.1:8080/api/hello
curl -fsS http://127.0.0.1:8080/actuator/health
curl -fsS http://127.0.0.1:8080/actuator/health/liveness
curl -fsS http://127.0.0.1:8080/actuator/health/readiness
```

Cả bốn endpoint trả HTTP 200. API trả `"environment":"docker-lab"` và cả ba endpoint health trả `"status":"UP"`.

## Mục 5 — So sánh kích thước image

`Dockerfile.single-stage` build và chạy ứng dụng trên cùng image Maven/JDK 17. `Dockerfile` dùng stage runtime với JRE 17 và copy riêng JAR.

```bash
docker build -f Dockerfile.single-stage -t devops-demo:single-stage .
docker build --target runtime -t devops-demo:runtime .
docker image inspect --format '{{index .RepoTags 0}} {{.Size}}' \
  devops-demo:single-stage devops-demo:runtime
docker history devops-demo:single-stage
docker history devops-demo:runtime
```

| Image | Kích thước theo `docker image inspect` |
|---|---:|
| `devops-demo:single-stage` | 370.827.307 byte (371 MB) |
| `devops-demo:runtime` | 131.254.641 byte (131 MB) |

Image runtime nhỏ hơn khoảng 240 MB, tương đương 65% theo cùng phép đo.

`docker history` cho thấy image single-stage giữ layer tải dependency (121 MB), layer copy mã nguồn và layer chạy `verify` (34 MB). Layer chứa ứng dụng trong image runtime chỉ copy JAR (23,8 MB) vào `/app/app.jar`.

## Mục 7 — HEALTHCHECK và graceful shutdown

Thêm vào stage runtime của `Dockerfile`.

```dockerfile
HEALTHCHECK --interval=10s --timeout=3s --start-period=30s --retries=3 \
    CMD curl -fsS "http://127.0.0.1:${SERVER_PORT:-8080}/actuator/health" || exit 1

STOPSIGNAL SIGTERM
ENTRYPOINT ["java", "-jar", "/app/app.jar"]
```

`HEALTHCHECK` chạy lệnh kiểm tra bên trong container. Image JRE hiện tại đã có `curl`. Cú pháp shell `${SERVER_PORT:-8080}` dùng giá trị của `SERVER_PORT` nếu có, mặc định là 8080 nếu biến chưa được đặt hoặc rỗng.

- `--interval=10s` kiểm tra định kỳ mỗi 10 giây.
- `--timeout=3s` giới hạn thời gian cho mỗi lần kiểm tra.
- `--start-period=30s` cho ứng dụng thời gian khởi động trước khi tính các lần kiểm tra thất bại.
- `--retries=3` chuyển trạng thái thành `unhealthy` sau ba lần thất bại liên tiếp.

`curl` trả mã thoát 0 khi kiểm tra thành công, còn `|| exit 1` báo lỗi cho Docker nếu kiểm tra thất bại.

Health status của container có ba giá trị:

- `starting` — đang chờ lần kiểm tra thành công đầu tiên.
- `healthy` — kiểm tra thành công.
- `unhealthy` — kiểm tra thất bại liên tiếp đủ số lần quy định.

Health status tồn tại song song với trạng thái tiến trình. Container có thể vẫn `Running` nhưng `unhealthy`. Docker chỉ đánh dấu trạng thái sức khỏe, không tự restart container khi health check thất bại.

```bash
docker ps
```

Kết quả thực tế khi container đã khởi động:

```text
CONTAINER ID   IMAGE                 COMMAND                  CREATED          STATUS                    PORTS                      NAMES
f69154850ac2   devops-demo:runtime   "java -jar /app/app.…"   39 seconds ago   Up 23 seconds (healthy)   127.0.0.1:8080->8080/tcp   devops-demo-health
```

Health status được hiển thị ở cột `STATUS`.

Cấu hình Spring Boot trong `application.yml` để ứng dụng hoàn thành các request đang xử lý khi shutdown.

```yaml
spring:
  lifecycle:
    timeout-per-shutdown-phase: 20s

server:
  shutdown: graceful
```

`ENTRYPOINT` dạng JSON chạy Java trực tiếp làm PID 1. Khi `docker stop`, Docker gửi `SIGTERM` cho Java để Spring Boot bắt đầu graceful shutdown. Docker gửi `SIGKILL` nếu container vẫn chạy sau thời gian chờ.

```bash
docker build --target runtime -t devops-demo:runtime .
docker run -d --name devops-demo-health \
  -p 127.0.0.1:8080:8080 \
  -e APP_ENVIRONMENT=docker-lab \
  devops-demo:runtime
docker ps --filter name=devops-demo-health
docker stop -t 30 devops-demo-health
docker logs --tail 20 devops-demo-health
```

Chờ container chuyển từ `starting` sang `healthy` trước khi dừng. `docker stop -t 30` cho container tối đa 30 giây để shutdown; log Spring Boot sẽ hiển thị quá trình graceful shutdown.

## Mục 8 — Image tag và digest

```bash
commit_sha=$(git rev-parse --short HEAD)
docker tag devops-demo:runtime devops-demo:local
docker tag devops-demo:runtime "devops-demo:sha-$commit_sha"
docker images devops-demo
```

`git rev-parse --short HEAD` lấy SHA rút gọn của commit hiện tại. `docker tag` tạo thêm tên tham chiếu cho image đã có.

```text
REPOSITORY    TAG           IMAGE ID       CREATED          SIZE
devops-demo   local         5ce6fa6243a4   11 minutes ago   472MB
devops-demo   runtime       5ce6fa6243a4   11 minutes ago   472MB
devops-demo   sha-0a2eba3   5ce6fa6243a4   11 minutes ago   472MB
```

Cả ba tag cùng trỏ đến một image ID.

```text
runtime     ──┐
local       ──┼── 5ce6fa6243a4
sha-0a2eba3 ──┘
```

`docker tag` tạo thêm tham chiếu đến image hiện có. Các tag dùng chung image và các layer.

### Xóa image và tag

- `docker rmi devops-demo:runtime` xóa tag `runtime`. Image vẫn tồn tại vì các tag khác còn tham chiếu đến nó.
- `docker rmi 5ce6fa6243a4` báo lỗi conflict nếu image ID đang có nhiều tag tham chiếu.
- `docker rmi -f 5ce6fa6243a4` buộc xóa các tag tham chiếu đến image ID. Dữ liệu layer vẫn có thể được giữ nếu còn được container hoặc image khác sử dụng.

```bash
docker image inspect --format '{{json .RepoDigests}}' devops-demo:local
```

```text
["devops-demo@sha256:5ce6fa6243a43e05eee5c8a41797a98ba2e19052bd69971ffa0f6b5059719bcd"]
```

- **Tag (mutable)** như `devops-demo:local` có thể trỏ sang image khác khi build hoặc tag lại. Tag chứa commit SHA cũng có tính chất này.
- **Digest (immutable)** là SHA-256 của nội dung manifest hoặc image index. Nội dung thay đổi sẽ tạo digest khác. Khi pull từ registry bằng `repository@sha256:...`, Docker lấy đúng phiên bản đã định danh.
- Tag theo commit SHA giúp truy vết mã nguồn. Trong CI/CD, build từ commit đã checkout sạch để tag phản ánh phiên bản source chính xác. Trong lần thực hành này, working tree còn thay đổi chưa commit nên `sha-0a2eba3` chỉ tham chiếu đến commit HEAD hiện tại.
