# 05. Quản lý Thay đổi Yêu cầu (Change Requests), Baseline & Nhật ký AI

## 1. Lịch sử Phiên bản & Baseline Yêu cầu

| Phiên bản | Ngày | Nội dung thay đổi | Người phê duyệt | Trạng thái |
| :-: | :-: | :--- | :--- | :-: |
| **v1.0** | 15/01/2027 | Baseline bộ yêu cầu ban đầu (`NEED-01..10`, `FEAT-01..10`, `UC-01..06, 08..14`, `SUPL-01..05`) | Product Owner & Phòng ĐT | Baselined |
| **v1.1** | 16/01/2027 | Thực hiện `CR-01`: Bổ sung `UC-07` và `SUPL-06..08` sau khi rà soát GAP bằng AI | CCB / Lead BA | Baselined |

---

## 2. Nhật ký Yêu cầu Thay đổi (Change Request Log)

### `CR-01`: Bổ sung Use Case Hủy/Rút học phần và các Yêu cầu Bảo mật/Sao lưu
- **Người đề xuất:** Lead BA (sau phiên AI Review) | **Trạng thái:** `Approved`
- **Các mã yêu cầu bị ảnh hưởng:** `FEAT-03`, `FEAT-08`, `FEAT-09`, `UC-07` (mới), `SUPL-06..08` (mới)
- **Lý do thay đổi:**
  - Bộ yêu cầu v1.0 thiếu luồng ngoại lệ cho phép sinh viên hủy/rút môn trong thời gian đăng ký.
  - Thiếu đặc tả rõ ràng về phân quyền RBAC, ghi vết sửa điểm (Audit Log) và sao lưu dữ liệu (Backup/Recovery).
- **Đánh giá tác động (Impact Analysis):**
  - *Phạm vi:* Thêm 1 UC (`UC-07`) vào Release 1 và 3 NFR (`SUPL-06`, `SUPL-07`, `SUPL-08`) vào kiến trúc lõi.
  - *Tiến độ & Chi phí:* Phát hiện ở giai đoạn phân tích nên chi phí bổ sung thấp (theo quy tắc `1:10:100`), không làm trễ mốc bàn giao Release 1.
- **Quyết định CCB:** **Phê duyệt (`Approved`)** — Đã cập nhật vào [03_Features_UC_SUPL.md](03_Features_UC_SUPL.md), [04_Traceability_Matrix.md](04_Traceability_Matrix.md) và `data/TMS_Requirements.csv`.

---

## 3. Nhật ký Sử dụng AI Hỗ trợ (AI Usage Log)

| Giai đoạn | Prompt đã dùng (Tóm tắt) | Đánh giá chất lượng đầu ra của AI |
| :--- | :--- | :--- |
| Phân tích Stakeholder & NEED | Gợi ý Stakeholder, bảng kế hoạch thu thập và chuẩn hóa 10 NEED cho TMS. | Tốt về cấu trúc, nhưng cần sinh viên bổ sung thuộc tính `Origin` bắt buộc và tinh chỉnh sát quy chế đào tạo tín chỉ. |
| Đặc tả BPMN As-Is / To-Be | Đặc tả 5 yếu tố (đầu/cuối, hoạt động, vai trò, input/output, ngoại lệ) cho quy trình đăng ký môn. | Đúng luồng nghiệp vụ; đã bổ sung nhánh ngoại lệ hết sĩ số/trùng lịch và vẽ sơ đồ trực quan trong `docs/images/`. |
| Review FEAT, UC, SUPL | Đóng vai Senior BA rà soát ma trận dấu vết và tìm GAP trong tập yêu cầu TMS. | Phát hiện chính xác GAP thiếu `UC-07` và `SUPL-06..08`. Gợi ý tích hợp thanh toán học phí được đưa vào Backlog R3/R4 để giữ gọn phạm vi. |
