# 01 — Linux CLI, process và network

Chạy trên Linux VM local, Linux container hoặc EC2 chỉ khi đã học bài 07. macOS terminal không thay thế hoàn toàn Linux.

## Thực hành
1. Tìm hiểu `pwd`, `ls -la`, `find`, `cat`, `less`, `head`, `tail`, `grep`, `du`, `df`.
2. Tạo user thường và thư mục app; đặt owner/group và quyền đọc/ghi tối thiểu.
3. Build app bằng `mvn verify`; chạy JAR bằng user thường, redirect stdout/stderr vào file.
4. Tìm PID (`ps`), port (`ss -lntp`), gọi endpoint bằng `curl`; xem log trực tiếp.
5. Gửi SIGTERM rồi SIGKILL, quan sát process và log. Tìm tiến trình chiếm port.
6. Làm app fail do sai port/quyền và chẩn đoán nguyên nhân từ log.
7. Viết script health check gọi `/actuator/health/readiness`, có timeout và exit code đúng.

## Hoàn thành khi
- Giải thích user/group/permission, PID/signal, port, stdout/stderr và exit status.
- Tìm được nguyên nhân app không start mà không đoán mò.
- Script trả thành công khi app ready và thất bại khi app dừng.
