# 03. Đặc tả Tính năng (FEAT), Use Case (UC), Yêu cầu Bổ sung (SUPL) & AI Review

## 1. Danh sách Tính năng (FEAT) và Thuộc tính

| ID | Tên FEAT | Mô tả ngắn | Nguồn (NEED) | Priority | Status | Complexity | Release | Owner |
| :--- | :--- | :--- | :-: | :-: | :-: | :-: | :-: | :--- |
| **FEAT-01** | Quản lý CTĐT & Môn học | CRUD môn học, khung CTĐT, thiết lập môn tiên quyết/song hành. | NEED-01 | High | Approved | Medium | R1 | Phòng ĐT |
| **FEAT-02** | Mở lớp & Xếp TKB | Mở lớp học phần theo kỳ, gán giảng viên, phòng học, kiểm tra trùng lịch. | NEED-02 | High | Approved | High | R1 | Phòng ĐT |
| **FEAT-03** | Đăng ký học phần online | Tìm kiếm lớp, đăng ký/hủy lớp trực tuyến, kiểm tra ràng buộc tự động. | NEED-03 | Critical | Approved | High | R1 | PO / SV |
| **FEAT-04** | Tra cứu TKB & Lịch thi | Hiển thị TKB cá nhân theo tuần/học kỳ và lịch thi cho SV/GV. | NEED-04 | High | Approved | Low | R1 | Sinh viên |
| **FEAT-05** | Quản lý lớp & Nhập điểm | Xem danh sách lớp, điểm danh, nhập điểm thành phần/cuối kỳ, xuất bảng điểm. | NEED-05 | High | Approved | Medium | R2 | Giảng viên |
| **FEAT-06** | Theo dõi tiến độ & Xét TN | Tính ĐTB tích lũy, cảnh báo học vụ, kiểm tra điều kiện tốt nghiệp. | NEED-06 | Medium | Proposed | High | R3 | Phòng ĐT |
| **FEAT-07** | Thông báo tự động (Email) | Gửi email xác nhận sau khi đăng ký thành công hoặc khi TKB thay đổi. | NEED-07 | Medium | Approved | Low | R1 | Tech Lead |
| **FEAT-08** | Tuân thủ quy chế & Audit Log | Áp dụng quy tắc tín chỉ Bộ GD&ĐT và ghi nhật ký mọi thao tác điểm/đăng ký. | NEED-08 | Critical | Approved | Medium | R1 | Pháp chế |
| **FEAT-09** | Tối ưu hiệu năng & Hạ tầng | Cấu hình chịu tải 5.000 CCU, CSDL PostgreSQL, giám sát uptime 99.5%. | NEED-09 | Critical | Approved | High | R1 | Admin |
| **FEAT-10** | Báo cáo & Thống kê BGH | Dashboard thống kê tỉ lệ đăng ký trực tuyến, phân bố điểm theo khoa/kỳ. | NEED-10 | Medium | Proposed | Medium | R3 | BGH |

---

## 2. Danh sách Use Case (UC)

| UC ID | Tên Use Case | Actor chính | Mô tả ngắn | FEAT nguồn | Priority |
| :--- | :--- | :--- | :--- | :-: | :-: |
| **UC-01** | Đăng nhập & Phân quyền | Tất cả người dùng | Xác thực tài khoản và điều hướng theo vai trò (SV, GV, PĐT, Admin). | FEAT-08 | Critical |
| **UC-02** | Quản lý danh mục môn học & tiên quyết | Phòng Đào tạo | Thêm/sửa/xóa môn học, số tín chỉ và điều kiện tiên quyết. | FEAT-01 | High |
| **UC-03** | Mở lớp học phần | Phòng Đào tạo | Tạo lớp học phần cho học kỳ, thiết lập sĩ số tối đa. | FEAT-02 | High |
| **UC-04** | Xếp thời khóa biểu | Phòng Đào tạo | Gán giảng viên, phòng học, ca học và kiểm tra xung đột lịch. | FEAT-02 | High |
| **UC-05** | Tìm kiếm & Xem lớp học phần mở | Sinh viên | Lọc danh sách lớp theo mã môn, tên môn, giảng viên, lịch học. | FEAT-03 | High |
| **UC-06** | Đăng ký học phần trực tuyến | Sinh viên | Chọn lớp, kiểm tra tiên quyết/trùng lịch/sĩ số và lưu đăng ký. | FEAT-03 | Critical |
| **UC-07** | Hủy / Rút học phần đã đăng ký | Sinh viên | Hủy đăng ký trong thời hạn cho phép, giải phóng sĩ số lớp. | FEAT-03 | High |
| **UC-08** | Xem thời khóa biểu cá nhân theo tuần | Sinh viên | Hiển thị TKB dạng lưới theo tuần, phòng học và giảng viên. | FEAT-04 | High |
| **UC-09** | Gửi email xác nhận đăng ký | Hệ thống TMS | Tự động gửi email chi tiết các môn đã đăng ký thành công. | FEAT-07 | Medium |
| **UC-10** | Xem danh sách lớp giảng dạy | Giảng viên | Tra cứu danh sách sinh viên đã đăng ký vào lớp phụ trách. | FEAT-05 | Medium |
| **UC-11** | Nhập điểm học phần | Giảng viên | Nhập điểm quá trình, điểm thi và lưu nháp/chốt bảng điểm. | FEAT-05 | High |
| **UC-12** | Xuất bảng điểm môn học | Giảng viên | Kết xuất bảng điểm chính thức ra định dạng PDF/Excel có chữ ký số. | FEAT-05 | High |
| **UC-13** | Xét cảnh báo học vụ & tốt nghiệp | Phòng Đào tạo | Tổng hợp tín chỉ tích lũy, GPA và xuất danh sách đạt chuẩn. | FEAT-06 | Medium |
| **UC-14** | Xem báo cáo thống kê đào tạo | Ban Giám hiệu | Xem biểu đồ tỉ lệ đăng ký trực tuyến và kết quả học tập. | FEAT-10 | Medium |

---

## 3. Danh sách Yêu cầu Bổ sung (SUPL / Non-functional)

| SUPL ID | Tên yêu cầu bổ sung | Loại FURPS+ | Mô tả chi tiết & Tiêu chí nghiệm thu | FEAT nguồn |
| :--- | :--- | :--- | :--- | :-: |
| **SUPL-01** | Thời gian phản hồi & Chịu tải | Performance | Phản hồi ≤ 2 giây với 5.000 người dùng đồng thời (CCU) khi đăng ký môn. | FEAT-09 |
| **SUPL-02** | Tính sẵn sàng hệ thống | Reliability | Uptime ≥ 99.5% trong giờ hành chính (07:00–18:00) và tuần đăng ký môn. | FEAT-09 |
| **SUPL-03** | Tính dễ sử dụng cho SV mới | Usability | Sinh viên năm nhất hoàn thành đăng ký trong ≤ 5 phút không cần hướng dẫn. | FEAT-03 |
| **SUPL-04** | Ràng buộc Cơ sở dữ liệu | + (Technical) | Hệ thống bắt buộc sử dụng PostgreSQL làm CSDL chính. | FEAT-09 |
| **SUPL-05** | Tuân thủ quy chế Bộ GD&ĐT | + (Legal) | Logic tính tín chỉ, thang điểm 10/4 và xét tốt nghiệp tuân thủ quy chế Bộ GD&ĐT. | FEAT-08 |
| **SUPL-06** | Bảo mật & Phân quyền (RBAC) | + (Security) | Mã hóa mật khẩu, HTTPS/TLS 1.3, kiểm soát truy cập theo vai trò. | FEAT-08 |
| **SUPL-07** | Lưu vết thao tác (Audit Log) | Supportability | Ghi nhận lịch sử thay đổi điểm và đăng ký (ai, lúc nào, giá trị cũ/mới). | FEAT-08 |
| **SUPL-08** | Sao lưu & Khôi phục dữ liệu | Reliability | Tự động backup CSDL hàng ngày, RPO ≤ 24h, RTO ≤ 4h. | FEAT-09 |

---

## 4. Kết quả AI Review & Xác định GAP

- **GAP 1 (Nghiệp vụ ngoại lệ):** Thiếu Use Case xử lý hủy/rút môn → **Đã bổ sung `UC-07`**.
- **GAP 2 (Bảo mật & An toàn dữ liệu):** Thiếu yêu cầu RBAC, Audit Log và Backup → **Đã bổ sung `SUPL-06`, `SUPL-07`, `SUPL-08`**.
- **GAP 3 (Tích hợp học phí):** AI đề xuất tích hợp cổng thanh toán học phí → **Ghi nhận vào Backlog giai đoạn mở rộng (Release 3/4)** để tránh phình phạm vi hiện tại.


---

## 5. Đặc tả chi tiết Use Case trọng tâm

### `UC-06`: Đăng ký học phần trực tuyến
- **Actor chính:** Sinh viên | **FEAT nguồn:** `FEAT-03` | **Độ ưu tiên:** Critical
- **Điều kiện tiên quyết (Precondition):** Sinh viên đã đăng nhập (`UC-01`) và đang trong thời gian mở cổng đăng ký học phần.
- **Luồng chính (Main Flow):**
  1. Sinh viên chọn chức năng *Đăng ký học phần* và tìm kiếm lớp học phần mở (`UC-05`).
  2. Sinh viên chọn các lớp mong muốn và nhấn *Xác nhận đăng ký*.
  3. Hệ thống kiểm tra tự động: (a) Đã đạt môn tiên quyết chưa; (b) Có trùng lịch học không; (c) Lớp còn sĩ số trống không; (d) Không vượt quá số tín chỉ tối đa theo quy chế (`SUPL-05`).
  4. Hệ thống lưu bản ghi đăng ký vào PostgreSQL (`SUPL-04`), giảm sĩ số trống và cập nhật TKB cá nhân (`UC-08`).
  5. Hệ thống kích hoạt gửi email xác nhận đăng ký thành công (`UC-09`).
- **Luồng ngoại lệ (Exception Flows):**
  - *E1 (Trùng lịch / Thiếu tiên quyết / Hết sĩ số):* Hệ thống từ chối lưu lớp vi phạm và hiển thị thông báo lỗi cụ thể để sinh viên chọn lại.
- **Hậu điều kiện (Postcondition):** Đăng ký được ghi nhận, sĩ số lớp cập nhật tức thời, email xác nhận đã gửi.

### `UC-11`: Nhập điểm học phần
- **Actor chính:** Giảng viên | **FEAT nguồn:** `FEAT-05` | **Độ ưu tiên:** High
- **Điều kiện tiên quyết (Precondition):** Giảng viên đã đăng nhập với đúng quyền phụ trách lớp học phần (`SUPL-06`).
- **Luồng chính (Main Flow):**
  1. Giảng viên mở danh sách lớp giảng dạy (`UC-10`) và chọn chức năng *Nhập điểm*.
  2. Giảng viên nhập điểm thành phần (chuyên cần, giữa kỳ) và điểm thi cuối kỳ theo thang điểm 10 (`SUPL-05`).
  3. Giảng viên chọn *Lưu nháp* hoặc *Chốt bảng điểm*.
  4. Hệ thống kiểm tra hợp lệ (0.0 – 10.0), lưu dữ liệu và ghi nhật ký thay đổi vào Audit Log (`SUPL-07`).
- **Luồng ngoại lệ (Exception Flows):**
  - *E1 (Điểm ngoài khoảng 0–10 hoặc sai định dạng):* Hệ thống tô đỏ ô nhập và yêu cầu nhập lại.
  - *E2 (Sửa điểm sau khi đã chốt):* Hệ thống khóa chỉnh sửa trực tiếp, yêu cầu gửi yêu cầu điều chỉnh điểm tới Phòng Đào tạo/Khảo thí.
- **Hậu điều kiện (Postcondition):** Điểm học phần được lưu trữ an toàn và sẵn sàng xuất bảng điểm (`UC-12`).
