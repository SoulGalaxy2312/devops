# 04 — Kubernetes local với kind

## Thực hành
1. Cài Docker, `kubectl`, `kind`; tạo cluster một node.
2. Build image bài 03 và load image vào kind.
3. Viết Namespace, Deployment 2 replicas và ClusterIP Service cho app.
4. Đặt readiness/liveness/startup probe vào các Actuator endpoint phù hợp.
5. `kubectl get`, `describe`, `logs`, `port-forward`; gọi API và health.
6. Đặt image sai để quan sát `ImagePullBackOff`; xem Events và sửa.
7. Đặt port/env sai để quan sát lỗi startup/readiness; sửa và chờ rollout healthy.
8. Cập nhật image và `kubectl rollout status`; cố ý deploy lỗi rồi `kubectl rollout undo`.
9. Thêm resource requests/limits; quan sát pod state và giải thích scheduling.

## Hoàn thành khi
- Triển khai được từ manifest lưu trong Git.
- Phân biệt được pod/container, Deployment/ReplicaSet, Service và probe.
- Debug được lỗi qua events/logs và rollback được revision.

Kind giúp học Kubernetes local; không mô phỏng đủ load balancer, IAM, storage hay độ sẵn sàng của cloud.
