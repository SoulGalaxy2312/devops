# 05 — CI test/build với GitHub Actions

Thực hiện sau khi app local và Git đã rõ. Tạo workflow pull request/push dùng Java 17, Maven cache và `mvn --batch-mode verify`.

## Thực hành
1. Push source lên GitHub và tạo workflow CI.
2. Tạo pull request; xác nhận job chạy trên runner sạch và test pass.
3. Làm test fail, xác nhận workflow fail và merge check chặn; sửa lại.
4. Upload Surefire test report/JAR làm artifact khi build thành công.
5. Đặt permissions tối thiểu, tránh secrets ở CI test từ pull request fork.
6. Thêm concurrency để hủy run cũ cùng branch; xem cache Maven có hoạt động.

## Hoàn thành khi
- Mỗi pull request đều build/test tự động; lỗi test làm status check fail.
- Hiểu runner ephemeral, cache khác artifact và vì sao không cần self-hosted runner.

Chặng này không deploy AWS.
