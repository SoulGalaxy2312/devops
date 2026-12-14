# AWS sandbox: chi phí và an toàn

AWS free tier/free plan, credit, thời hạn và tài nguyên đủ điều kiện phụ thuộc loại tài khoản, ngày đăng ký, region và thay đổi chính sách. Trước mỗi lab, đọc Billing/Free Tier trong account và trang giá chính thức; đừng dựa vào bài hướng dẫn cũ hoặc giả định “free” nghĩa là không thể bị tính phí.

## Trước khi tạo EC2
- Bật MFA cho root; không tạo root access key.
- Dùng IAM identity cá nhân, quyền tối thiểu. Workload trên EC2 dùng instance role khi cần AWS API.
- Tạo AWS Budget và cảnh báo chi phí/credit; alert có thể đến trễ và không phải hard spending limit.
- Chọn region, AMI, instance, EBS, IP và phương thức kết nối rồi kiểm tra chi phí từng loại.
- Security Group chỉ mở port cần thiết. Nếu buộc dùng SSH, giới hạn source về IP hiện tại `/32`; không mở 22 cho `0.0.0.0/0`.
- Không commit AWS credentials, private key, `.env` hoặc secret vào Git.

## Khi deploy
- Ưu tiên GitHub OIDC → AWS STS → IAM role giới hạn repo/branch/environment, không dùng access key lâu hạn.
- Nếu pipeline SSH vào EC2, OIDC chỉ xác thực AWS API, không tự tạo kênh SSH. Cần thiết kế riêng quyền/kênh truy cập; cân nhắc SSM Run Command.
- Chỉ dùng dữ liệu giả. Không mở app/public endpoint nếu không cần.
- Kiểm tra logs và health, rồi teardown ngay sau bài tập.

## Teardown và xác nhận
- Terminate EC2; kiểm tra EBS volume/snapshot, Elastic IP, load balancer, NAT Gateway, VPC endpoint, registry images, log retention và mọi region đã dùng.
- Xem lại Billing/Cost Explorer/Free Tier usage sau teardown; một số chi phí cập nhật trễ.
- Ghi tài nguyên đã xóa và ngày kiểm tra vào notes.

Nguồn chính thức: [AWS Free Tier](https://aws.amazon.com/free/), [EC2 Free Tier usage](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-free-tier-usage.html), [EC2 connect options](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/connect.html), [GitHub Actions OIDC với AWS](https://docs.github.com/en/actions/how-tos/secure-your-work/security-harden-deployments/oidc-in-aws).
