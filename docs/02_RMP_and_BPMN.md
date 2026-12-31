# 02. Kế hoạch Quản lý Yêu cầu (RMP) & Mô hình hóa Quy trình BPMN

## 1. Kế hoạch Quản lý Yêu cầu (Requirements Management Plan)

- **Mô hình quy trình áp dụng:** **Hybrid (RUP/Waterfall cho Khởi tạo & Kiến trúc lõi + Agile/Scrum cho phát triển tăng dần)**.
  - *Giai đoạn Khởi tạo:* Chốt các yêu cầu tuân thủ quy chế Bộ GD&ĐT (`NEED-08`), mô hình dữ liệu đào tạo lõi (`NEED-01`) và kiến trúc hạ tầng (`NEED-09`).
  - *Giai đoạn Phát triển:* Triển khai cuốn chiếu theo các Release (`R1`: Đăng ký môn & TKB; `R2`: Quản lý điểm; `R3`: Xét tốt nghiệp & Báo cáo BGH).
- **Quy ước định danh:** `NEED-xx` → `FEAT-xx` → `UC-xx` / `SUPL-xx` → `CR-xx`.
- **Quản lý thuộc tính & Dấu vết:** Toàn bộ thuộc tính (`Origin`, `Priority`, `Status`, `Complexity`, `Release`, `Owner`) và Ma trận dấu vết được duy trì tại [04_Traceability_Matrix.md](04_Traceability_Matrix.md) và `data/TMS_Requirements.csv`.
- **Kiểm soát thay đổi (Change Control):** Sử dụng GitHub Issues (mẫu `05-change-request.yml`) để ghi nhận, đánh giá tác động (Impact Analysis), phê duyệt (CCB/PO) và cập nhật tài liệu.

---

## 2. Quy trình nghiệp vụ TRƯỚC khi xây dựng TMS (As-Is)

Quy trình tổng thể Quản lý Đào tạo được tách thành 3 quy trình con:
1. **QT1:** Lập kế hoạch & Mở lớp học phần (Excel/Giấy)
2. **QT2:** Đăng ký học phần thủ công (Phiếu/Excel)
3. **QT3:** Giảng dạy & Nhập điểm (Sổ điểm/Excel)

![BPMN Tổng thể As-Is](images/bpmn_tong_the_asis.png)

### Đặc tả Quy trình con 2 (As-Is): Đăng ký học phần thủ công
- **a. Điểm bắt đầu & kết thúc:** Bắt đầu khi Phòng Đào tạo công bố danh sách môn mở; Kết thúc khi Sinh viên nhận được TKB chính thức (giấy/file tổng hợp).
- **b. Hoạt động nghiệp vụ:** (1) SV xem danh sách môn mở; (2) SV điền phiếu đăng ký giấy/email; (3) Phòng ĐT nhập liệu vào Excel; (4) Phòng ĐT kiểm tra thủ công trùng lịch, tiên quyết, sĩ số; (5) Chốt danh sách lớp & công bố bảng tin.
- **c. Người chịu trách nhiệm (Lanes):** Sinh viên & Phòng Đào tạo.
- **d. Đầu vào & Đầu ra:** *Đầu vào:* Danh sách môn mở, Phiếu đăng ký, Bảng điểm tích lũy. *Đầu ra:* File Excel danh sách lớp, TKB tổng hợp.
- **e. Ngoại lệ / Nhánh rẽ:** Phiếu đăng ký bị trùng lịch, thiếu môn tiên quyết hoặc lớp hết chỗ → Phòng ĐT gạch bỏ và thông báo SV nộp lại phiếu bổ sung.

![BPMN Đăng ký học phần As-Is](images/bpmn_dang_ky_asis.png)

---

## 3. Quy trình nghiệp vụ SAU khi xây dựng TMS (To-Be)

Trên hệ thống TMS, cả 3 quy trình con được số hóa và liên thông dữ liệu tự động trên một nền tảng thống nhất.

![BPMN Tổng thể To-Be](images/bpmn_tong_the_tobe.png)

### Đặc tả Quy trình con 2 (To-Be): Đăng ký học phần trực tuyến trên TMS
- **a. Điểm bắt đầu & kết thúc:** Bắt đầu khi cổng đăng ký trên TMS mở theo lịch; Kết thúc khi Sinh viên xem được TKB cá nhân và nhận Email xác nhận tự động.
- **b. Hoạt động nghiệp vụ:** (1) SV đăng nhập TMS & tìm kiếm lớp; (2) SV chọn lớp & nhấn Xác nhận; (3) TMS kiểm tra tự động tiên quyết, trùng lịch, sĩ số; (4) TMS lưu đăng ký, cập nhật sĩ số & tạo TKB cá nhân; (5) TMS gửi Email xác nhận.
- **c. Người chịu trách nhiệm (Lanes):** Sinh viên & Hệ thống TMS.
- **d. Đầu vào & Đầu ra:** *Đầu vào:* Tài khoản SV, Danh mục lớp mở trên CSDL, Lịch sử học tập. *Đầu ra:* Bản ghi đăng ký hợp lệ, TKB cá nhân tức thời, Email xác nhận.
- **e. Ngoại lệ / Nhánh rẽ:** Nếu hệ thống phát hiện trùng lịch, chưa đạt tiên quyết hoặc hết chỗ → TMS báo lỗi cụ thể ngay lập tức để SV chọn lớp khác.

![BPMN Đăng ký học phần To-Be](images/bpmn_dang_ky_tobe.png)
