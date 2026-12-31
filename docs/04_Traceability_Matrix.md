# 04. Ma trận Dấu vết Yêu cầu (Requirements Traceability Matrix - RTM)

## 1. Ma trận dấu vết `NEED ↔ FEAT`

| NEED ID | Tên NEED (Tóm tắt) | FEAT liên kết | Mức độ bao phủ |
| :-: | :--- | :--- | :--- |
| **NEED-01** | Quản lý CTĐT & môn học | `FEAT-01` | 100% (1-1) |
| **NEED-02** | Mở lớp & xếp TKB | `FEAT-02` | 100% (1-1) |
| **NEED-03** | Đăng ký học phần trực tuyến | `FEAT-03`, `FEAT-09` | 100% (Chức năng + Hiệu năng) |
| **NEED-04** | Xem TKB & lịch thi | `FEAT-04` | 100% (1-1) |
| **NEED-05** | Nhập & xuất bảng điểm | `FEAT-05`, `FEAT-08` | 100% (Chức năng + Lưu vết) |
| **NEED-06** | Tiến độ & xét tốt nghiệp | `FEAT-06` | 100% (1-1) |
| **NEED-07** | Gửi email xác nhận | `FEAT-07` | 100% (1-1) |
| **NEED-08** | Tuân thủ quy chế Bộ GD&ĐT | `FEAT-01`, `FEAT-03`, `FEAT-05`, `FEAT-08` | 100% (Xuyên suốt) |
| **NEED-09** | Hiệu năng 5.000 CCU, PostgreSQL | `FEAT-09` | 100% (1-1) |
| **NEED-10** | Báo cáo thống kê BGH | `FEAT-10` | 100% (1-1) |

---

## 2. Ma trận dấu vết `FEAT ↔ UC` và `FEAT ↔ SUPL`

| FEAT ID | Tên FEAT | Các Use Case (`UC`) thực hiện | Các Yêu cầu bổ sung (`SUPL`) áp dụng |
| :-: | :--- | :--- | :--- |
| **FEAT-01** | Quản lý CTĐT & Môn học | `UC-02` | `SUPL-05` |
| **FEAT-02** | Mở lớp & Xếp TKB | `UC-03`, `UC-04` | `SUPL-05` |
| **FEAT-03** | Đăng ký học phần online | `UC-05`, `UC-06`, `UC-07` | `SUPL-01`, `SUPL-02`, `SUPL-03`, `SUPL-05` |
| **FEAT-04** | Tra cứu TKB & Lịch thi | `UC-08` | `SUPL-01`, `SUPL-02` |
| **FEAT-05** | Quản lý lớp & Nhập điểm | `UC-10`, `UC-11`, `UC-12` | `SUPL-05`, `SUPL-06`, `SUPL-07` |
| **FEAT-06** | Theo dõi tiến độ & Xét TN | `UC-13` | `SUPL-05` |
| **FEAT-07** | Thông báo tự động (Email) | `UC-09` | `SUPL-01` |
| **FEAT-08** | Tuân thủ quy chế & Audit Log | `UC-01` | `SUPL-05`, `SUPL-06`, `SUPL-07` |
| **FEAT-09** | Tối ưu hiệu năng & Hạ tầng | *(Hạ tầng dùng chung toàn hệ thống)* | `SUPL-01`, `SUPL-02`, `SUPL-04`, `SUPL-08` |
| **FEAT-10** | Báo cáo & Thống kê BGH | `UC-14` | `SUPL-06` |
