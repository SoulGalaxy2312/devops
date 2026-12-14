# 3. Các stage cần nắm

## CI: mỗi pull request và push
1. **Trigger và kiểm soát đầu vào** — chạy trên pull request/push/tag phù hợp; giới hạn quyền token.
2. **Checkout** — lấy đúng commit; cân nhắc pin action theo SHA trong môi trường nghiêm ngặt.
3. **Thiết lập toolchain** — JDK/Maven, cache dependency có khóa; tránh cache artifact nhạy cảm.
4. **Kiểm tra định dạng và static analysis** — format, lint, compiler warnings, SAST.
5. **Unit test** — nhanh, cô lập, báo cáo rõ.
6. **Integration test** — database/service phụ trợ bằng Testcontainers hoặc service container; test migration.
7. **Coverage và quality gate** — ngưỡng có ý nghĩa, quản lý baseline.
8. **Dependency và secret scan** — phát hiện thư viện lỗi thời/secret lộ; fail theo policy.
9. **Build artifact** — tạo JAR duy nhất, có version/commit metadata; lưu artifact để tải và promotion.
10. **Package container** — build image reproducible; tag bằng commit SHA, metadata và provenance.
11. **Container scan/SBOM/signing** — scan lỗ hổng, xuất SBOM, ký/attest khi phù hợp.

## CD: phát hành có kiểm soát
12. **Publish** — đẩy image tới GHCR hoặc registry; dùng quyền tối thiểu, không dùng credential cá nhân dài hạn nếu có OIDC phù hợp.
13. **Deploy staging** — cấu hình qua environment, migration an toàn, readiness probe.
14. **Smoke/e2e test** — xác nhận endpoint và luồng nghiệp vụ trên bản đã deploy.
15. **Approval và deploy production** — GitHub Environment protection, approval, concurrency; giữ cùng digest qua môi trường.
16. **Verify/observe** — theo dõi error rate, latency, logs và health sau deploy.
17. **Rollback** — quay về image digest trước; migration cần tương thích ngược và kế hoạch xử lý dữ liệu.

## Ánh xạ demo hiện tại

Workflow `.github/workflows/ci.yml` đã làm checkout → setup Java/cache Maven → `mvn verify` (compile/test/package/verify) → upload JAR. Dockerfile hỗ trợ build local. Chưa tự động publish image hay deploy vì chưa chọn hạ tầng; có thể học toàn bộ CI và đóng gói mà không cần server public.

Pipeline production cần thêm policy cho quyền, dependency/action pinning, scan, secrets, environments, artifact promotion, observability và rollback theo threat model thực tế.
