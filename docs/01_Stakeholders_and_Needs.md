# 01. Danh sách Stakeholder, Kế hoạch Thu thập & Danh sách NEED

## 1. Danh sách Stakeholder của dự án TMS

| STT | Loại Stakeholder | Stakeholder đại diện | Vai trò trong dự án |
| :-: | :--- | :--- | :--- |
| 1 | Lãnh đạo / Sponsor | Ban Giám hiệu (Phó Hiệu trưởng phụ trách Đào tạo) | Định hướng chiến lược, phê duyệt ngân sách & KPI chuyển đổi số |
| 2 | Quản lý nghiệp vụ | Trưởng phòng Đào tạo & Chuyên viên đào tạo | Business Owner — quy định quy trình mở lớp, xếp TKB, đăng ký môn |
| 3 | Người dùng cuối (GV) | Giảng viên các khoa | Giảng dạy, điểm danh, nhập điểm và xuất bảng điểm môn học |
| 4 | Người dùng cuối (SV) | Sinh viên năm 1–4 | Đăng ký học phần, xem TKB cá nhân, xem lịch thi và kết quả học tập |
| 5 | Khảo thí & ĐBCL | Phòng Khảo thí & Đảm bảo chất lượng | Quản lý lịch thi, quy chế điểm, xét cảnh báo học vụ và tốt nghiệp |
| 6 | Pháp chế / Tuân thủ | Phòng Pháp chế | Đảm bảo hệ thống tuân thủ quy chế đào tạo tín chỉ của Bộ GD&ĐT |
| 7 | Kỹ thuật / Vận hành | Tech Lead & Quản trị hệ thống (Phòng CNTT) | Đảm bảo hạ tầng, hiệu năng, bảo mật, CSDL PostgreSQL và uptime |

---

## 2. Kế hoạch thu thập yêu cầu (Bảng 1)

| Loại stakeholder | Stakeholder đại diện | Kỹ thuật thu thập | Lý do lựa chọn kỹ thuật | BA chịu trách nhiệm | Bắt đầu | Kết thúc | Kết quả thu thập |
| :--- | :--- | :--- | :--- | :--- | :-: | :-: | :--- |
| Lãnh đạo / Sponsor | Phó Hiệu trưởng phụ trách Đào tạo | Phỏng vấn 1-1 | Nắm bắt mục tiêu chiến lược, KPI (tỉ lệ đăng ký online 90%) | Nguyễn Văn A | 02/01/2027 | 03/01/2027 | Biên bản phỏng vấn BGH |
| Quản lý nghiệp vụ | Trưởng phòng ĐT & Chuyên viên | Workshop & Phân tích tài liệu | Quy trình mở lớp, xếp TKB & quy chế tín chỉ phức tạp | Nguyễn Văn A | 04/01/2027 | 07/01/2027 | Tài liệu quy trình As-Is |
| Người dùng cuối (GV) | Đại diện Giảng viên các khoa | Focus Group & Quan sát | Hiểu thao tác thực tế khi nhập điểm và khó khăn hiện tại | Trần Thị B | 08/01/2027 | 10/01/2027 | Biên bản Focus Group GV |
| Người dùng cuối (SV) | Sinh viên năm 1–4 | Khảo sát (Survey) | Số lượng SV lớn, cần thu thập ý kiến diện rộng | Trần Thị B | 08/01/2027 | 14/01/2027 | Báo cáo khảo sát 500+ SV |
| Pháp chế / Tuân thủ | Chuyên viên Phòng Pháp chế | Phân tích tài liệu & Phỏng vấn | Rà soát điều khoản bắt buộc theo quy chế Bộ GD&ĐT | Nguyễn Văn A | 11/01/2027 | 12/01/2027 | Checklist tuân thủ pháp lý |
| Kỹ thuật / Vận hành | Tech Lead & Quản trị HT | Phỏng vấn kỹ thuật | Xác định NFR (5.000 CCU, ≤2s, PostgreSQL, uptime 99.5%) | Lê Văn C | 13/01/2027 | 15/01/2027 | Tài liệu ràng buộc hạ tầng |

---

## 3. Danh sách NEED (Bắt buộc có thuộc tính `Origin`)

| ID | Tên / Mô tả NEED | Origin (Nguồn gốc) | Priority | Status | Rationale (Lý do nghiệp vụ) |
| :--- | :--- | :--- | :-: | :-: | :--- |
| **NEED-01** | Quản lý danh mục chương trình đào tạo, môn học và điều kiện tiên quyết. | Phòng Đào tạo (Workshop) | High | Approved | Làm nền tảng dữ liệu chuẩn cho việc mở lớp và kiểm tra điều kiện đăng ký. |
| **NEED-02** | Lập kế hoạch mở lớp học phần và xếp thời khóa biểu tự động/trực tuyến. | Phòng Đào tạo (Workshop) | High | Approved | Giảm sai sót xếp trùng phòng/giảng viên và tiết kiệm thời gian chuẩn bị học kỳ. |
| **NEED-03** | Hỗ trợ sinh viên đăng ký học phần trực tuyến nhanh chóng (≤ 5 phút), giảm 80% xử lý thủ công. | Sinh viên (Survey) & PO / Trưởng phòng ĐT | Critical | Approved | Giải quyết nghẽn cổ chai lớn nhất mỗi đầu học kỳ, nâng cao trải nghiệm sinh viên. |
| **NEED-04** | Cho phép sinh viên tra cứu thời khóa biểu cá nhân theo tuần và lịch thi trực tuyến. | Sinh viên (Survey) | High | Approved | Sinh viên cần theo dõi lịch học chính xác, cập nhật tức thời khi có thay đổi. |
| **NEED-05** | Hỗ trợ giảng viên quản lý danh sách lớp, nhập điểm và xuất bảng điểm môn học. | Giảng viên (Focus Group) | High | Approved | Thay thế sổ điểm giấy/Excel rời rạc, đảm bảo tính chính xác và đồng bộ điểm. |
| **NEED-06** | Theo dõi tiến độ học tập, cảnh báo học vụ và hỗ trợ xét tốt nghiệp. | Phòng Đào tạo & Phòng Khảo thí | Medium | Approved | Giúp nhà trường phát hiện sớm sinh viên yếu và rút ngắn thời gian xét tốt nghiệp. |
| **NEED-07** | Tự động gửi email/thông báo xác nhận sau khi đăng ký thành công hoặc thay đổi lịch. | Sinh viên (Survey) | Medium | Approved | Cung cấp bằng chứng xác nhận giao dịch và giúp sinh viên yên tâm. |
| **NEED-08** | Hệ thống phải tuân thủ quy chế đào tạo tín chỉ của Bộ GD&ĐT và lưu vết thao tác. | Phòng Pháp chế (Checklist) | Critical | Approved | Yêu cầu bắt buộc về mặt pháp lý, đảm bảo giá trị pháp lý của bảng điểm và bằng cấp. |
| **NEED-09** | Đảm bảo hiệu năng (≤ 2s với 5.000 CCU), uptime 99.5% và dùng CSDL PostgreSQL. | Tech Lead & Quản trị HT | Critical | Approved | Tránh sập hệ thống vào giờ cao điểm đăng ký môn và phù hợp năng lực vận hành IT. |
| **NEED-10** | Cung cấp báo cáo thống kê tỉ lệ đăng ký trực tuyến (mục tiêu 90% trong 2 năm) và kết quả học tập. | Ban Giám hiệu (Interview) | Medium | Approved | Phục vụ công tác điều hành và đánh giá hiệu quả đầu tư chuyển đổi số. |
