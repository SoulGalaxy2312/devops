# 07 — Tạo EC2 sandbox có kiểm soát

Đọc [AWS cost and safety](../docs/aws-cost-and-safety.md) trước. AWS Free Tier/credits và giá thay đổi theo tài khoản, ngày đăng ký và region; không giả định lab miễn phí.

## Thực hành
1. Bật MFA cho root, không tạo root access key; tạo IAM operator với quyền cần thiết và MFA.
2. Bật budget/alerts và xem Free Tier/credit usage.
3. Chọn region, AMI, instance type, EBS và access method; xác nhận mức giá ngay trong AWS console.
4. Launch một EC2 Linux nhỏ đủ chạy app; security group mở đúng port cần thiết, SSH chỉ từ IP hiện tại hoặc dùng SSM.
5. Đăng nhập, kiểm tra OS/disk/memory/network; tạo user app non-root, cài Java 17 hoặc Docker.
6. Deploy JAR thủ công, chạy systemd, cấu hình port và health check.
7. Kiểm tra app từ máy local nếu bạn chủ động mở inbound port; sau đó đóng port không cần thiết.
8. Terminate instance và xóa tài nguyên liên quan; kiểm tra billing sau teardown.

## Hoàn thành khi
- Có thể giải thích VPC/subnet/route/Security Group/IAM role/EC2/EBS.
- App chạy và health được kiểm tra; biết kết nối nào đang public.
- Hoàn tất teardown và xác minh không còn tài nguyên tính phí.
