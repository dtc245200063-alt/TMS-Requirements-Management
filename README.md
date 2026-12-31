# Hệ thống Quản lý Yêu cầu (RM) — Dự án TMS (Training Management System)

> Kho lưu trữ (Repository) xây dựng hệ thống **Quản lý Yêu cầu (Requirements Management - RM)** cho dự án **TMS — Hệ thống Quản lý Đào tạo**, phục vụ học phần *Phân tích và Quản lý Yêu cầu*.

## 1. Thông tin chung
- **Dự án:** Hệ thống Quản lý Đào tạo (TMS - Training Management System)
- **Sinh viên thực hiện:** Lương Việt Anh (`dtc245200063@ictu.edu.vn`)
- **Mô hình quy trình áp dụng:** Hybrid (Kết hợp RUP/Waterfall cho giai đoạn Khởi tạo & Kiến trúc lõi + Agile/Scrum cho phát triển tăng dần theo từng Release)
- **Công cụ RM:** GitHub (Repository + Markdown Docs + Issue Templates + Labels + GitHub Projects/Issues)

---

## 2. Cấu trúc kho tài liệu (Repository Structure)

```text
TMS-Requirements-Management/
├── README.md                          # Tổng quan hệ thống RM & hướng dẫn sử dụng
├── docs/
│   ├── 01_Stakeholders_and_Needs.md   # Danh sách Stakeholder, Kế hoạch thu thập & 10 NEED
│   ├── 02_RMP_and_BPMN.md             # Kế hoạch Quản lý Yêu cầu (RMP) & Sơ đồ BPMN (As-Is / To-Be)
│   ├── 03_Features_UC_SUPL.md         # Đặc tả 10 FEAT, 14 UC (kèm UC chi tiết), 8 SUPL & AI Review
│   ├── 04_Traceability_Matrix.md      # Ma trận dấu vết (RTM: NEED ↔ FEAT ↔ UC / SUPL)
│   ├── 05_Change_Requests_and_Baseline.md # Lịch sử Baseline, Change Request (CR-01) & Nhật ký AI
│   └── images/                        # Sơ đồ BPMN (As-Is & To-Be)
├── data/
│   └── TMS_Requirements.csv           # Dữ liệu tập trung 42 yêu cầu (import GitHub/Jira)
├── .github/
│   └── ISSUE_TEMPLATE/                # Biểu mẫu chuẩn tạo Issue trên GitHub
│       ├── 01-need.yml                # Biểu mẫu NEED
│       ├── 02-feature.yml             # Biểu mẫu Feature (FEAT)
│       ├── 03-use-case.yml            # Biểu mẫu Use Case (UC)
│       ├── 04-supplementary-nfr.yml   # Biểu mẫu Supplementary / NFR (SUPL)
│       └── 05-change-request.yml      # Biểu mẫu Yêu cầu thay đổi (CR)
└── scripts/
    └── setup_github_rm.ps1            # Script tạo Labels & đẩy toàn bộ 42 Issues lên GitHub
```

---

## 3. Quy ước định danh & Quản lý phân cấp Yêu cầu

Hệ thống RM quản lý yêu cầu theo 4 tầng liên kết chặt chẽ:

| Tầng yêu cầu | Mã định danh | Số lượng | Mô tả | Tài liệu chi tiết |
| :--- | :--- | :---: | :--- | :--- |
| **Nhu cầu (Needs)** | `NEED-01` → `NEED-10` | 10 | Nhu cầu gốc từ các Stakeholder (bắt buộc có `Origin`) | [01_Stakeholders_and_Needs.md](docs/01_Stakeholders_and_Needs.md) |
| **Tính năng (Features)** | `FEAT-01` → `FEAT-10` | 10 | Tính năng cấp cao đáp ứng các NEED | [03_Features_UC_SUPL.md](docs/03_Features_UC_SUPL.md) |
| **Ca sử dụng (Use Cases)** | `UC-01` → `UC-14` | 14 | Yêu cầu chức năng chi tiết tương tác giữa Actor và TMS | [03_Features_UC_SUPL.md](docs/03_Features_UC_SUPL.md) |
| **Yêu cầu bổ sung (SUPL)** | `SUPL-01` → `SUPL-08` | 8 | Yêu cầu phi chức năng (FURPS+: Hiệu năng, Bảo mật, Pháp lý...) | [03_Features_UC_SUPL.md](docs/03_Features_UC_SUPL.md) |

---

## 4. Quy trình Kiểm soát Thay đổi Yêu cầu (Change Control Process)

Mọi thay đổi sau khi Baseline phải thực hiện qua **GitHub Issues** bằng mẫu `Change Request (CR)`:
1. **Đề xuất (Proposed):** Tạo Issue dùng mẫu `05-change-request.yml`, gắn nhãn `type:change-request` và `status:proposed`.
2. **Đánh giá tác động (Impact Analysis):** BA & Tech Lead kiểm tra các `NEED / FEAT / UC / SUPL` bị ảnh hưởng qua [Ma trận dấu vết](docs/04_Traceability_Matrix.md), ước lượng chi phí & tiến độ.
3. **Phê duyệt (CCB / PO Review):** Hội đồng thay đổi (CCB) hoặc Product Owner phê duyệt (`status:approved`) hoặc từ chối (`status:rejected`).
4. **Cập nhật & Đồng bộ:** Cập nhật tài liệu Markdown, `TMS_Requirements.csv`, đóng Issue CR kèm commit reference.
