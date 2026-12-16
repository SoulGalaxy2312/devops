# 01. Linux CLI, process và network

## Lệnh Linux cơ bản

### `pwd`

In ra đường dẫn thư mục hiện tại (ví dụ: /Users/soulgalaxy/Desktop/devops/exercises)

### `ls -la`

Liệt kê tất cả file và thư mục, bao gồm cả file ẩn, dưới dạng thông tin chi tiết

- `-l`: Long Listing - hiển thị thông tin chi tiết
- `-a`: All - hiển thị tất cả, kể cả file ẩn bắt đầu bằng dấu .

```bash
ls -la
ls -l -a  # Tương đương với ls -la
```

### `find`

Tìm kiếm file và thư mục dựa trên tên, loại, kích thước, thời gian chỉnh sửa, quyền truy cập,...

Lệnh `find` mặc định tìm đệ quy qua các thư mục con.

```text
find [đường dẫn] [điều kiện] [hành động]
```

```bash
find . -name "application.yml"  # tìm file trong thư mục hiện tại và trong các thư mục con
find . -iname "application.yml"  # tìm không phân biệt chữ hoa chữ thường
find . -name "*.java"  # Tìm tất cả các file có đuôi java
find . -name ".env*"  # Tìm tất cả các file bắt đầu với .env
find . -type f  # Chỉ tìm file
find . -type d  # Chỉ tìm directory
find . -type d -name "target"  # Tìm thư mục có tên target
```

### `cat`

*concatenate*. Đọc, hiển thị, nối nội dung và tạo file văn bản

```bash
cat application.yml  # Hiển thị nội dung file
cat file1.txt file2.txt > combined.txt  # Nối nhiều file thành 1 file
```

### `less`

Đọc nội dung file theo từng trang, cho phép cuộn lên, cuộn xuống và tìm kiếm nội dung mà không cần tải toàn bộ file vào bộ nhớ ngay lập tức

### `head`

Hiển thị những dòng đầu tiên của file

```text
head [options] [file]
```

```bash
head -20 application.log  # hiển thị 20 dòng đầu tiên của file
```

### `tail`

Hiển thị những dòng cuối cùng của file

```text
tail [options] [file]
```

```bash
tail -20 application.log  # hiển thị 20 dòng cuối cùng của file
tail -f application.log  # Hiển thị log real time, -f là viết tắt của follow
```

Spring Boot app → `application.log` → `tail -f`

### `grep`

Tìm kiếm và lọc những dòng chứa nội dung hoặc pattern nhất định trong file hoặc output của command khác

```text
grep [options] "pattern" [file]
```

```bash
grep "ERROR" application.log  # hiển thị tất cả các dòng chứa từ ERROR trong file application.log
```

### `du`

*Disk usage*. Kiểm tra dung lượng ổ đĩa mà file hoặc thư mục đang chiếm dụng

```text
du [options] [path]
```

```bash
du -h .  # Hiển thị dung lượng của thư mục hiện tại và các thư mục con dưới dạng dễ đọc: KB MB GB
```

### `df`

*Disk free*. Kiểm tra tổng dung lượng, dung lượng đã sử dụng, và dung lượng còn trống của các filesystem trên hệ thống

```bash
df -h  # Hiển thị dung lượng dưới dạng KB MB GB
```

## Build và chạy ứng dụng Java

```bash
mvn verify
```

Chạy JAR bằng user thường và chuyển stdout/stderr vào file.

- `clean`: Xoá thư mục target từ lần build trước
- `verify`: Thực hiện các lifecycle phase đến bước kiểm tra chất lượng artifact

### Maven Default Lifecycle

- `validate`: Kiểm tra cấu hình project
- `compile`: Compile source code
- `test`: Chạy unit tests
- `package`: Đóng gói thành jar/ war
- `integration-test`: Chạy integration test nếu đã cấu hình
- `verify`: Kiểm tra artifact và kết quả test
- `install`: Lưu artifact vào local Maven repository
- `deploy`: Đưa artifact lên remote repository

**Artifact** là sản phẩm đầu ra được tạo ra trong quá trình build phần mềm, có thể được lưu trữ, phân phối hoặc triển khai lên server

Mã nguồn → Biên dịch → `target/backend-1.0.0.jar`

## Kiểm tra và dừng tiến trình

### Tìm PID với `ps`

`ps` (process status) hiển thị thông tin các tiến trình đang chạy trên hệ thống.

```bash
ps aux
ps aux | grep java  # Tìm tiến trình Java
```

- `a` hiển thị tiến trình của các user gắn với terminal.
- `u` hiển thị thông tin theo định dạng hướng người dùng.
- `x` bao gồm cả tiến trình không gắn với terminal.

### `SIGTERM` và `SIGKILL`

`SIGTERM` là tín hiệu Linux gửi cho tiến trình để yêu cầu nó dừng. Nếu ứng dụng đã cấu hình *graceful shutdown*, tiến trình có thể xử lý tín hiệu này để đóng kết nối, giải phóng tài nguyên và hoàn tất các request đang xử lý.

```yaml
server:
  shutdown: graceful
```

Gửi `SIGTERM` trước. Dùng `SIGKILL` khi cần buộc ứng dụng dừng.
