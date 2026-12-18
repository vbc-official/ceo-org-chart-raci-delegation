# Thiết kế sơ đồ tổ chức, ma trận phân quyền RACI và cơ chế giao việc

> **Nhóm chuyên môn:** Chiến lược CEO, Quản trị & Khởi nghiệp | **Kho độc lập:** `vbc-official/ceo-org-chart-raci-delegation` | **Giấy phép:** MIT

Xây dựng cấu trúc tổ chức theo chức năng (Accountability Chart), phân định rạch ròi trách nhiệm bằng ma trận RACI và thiết lập khung ủy quyền theo cấp bậc để CEO thoát khỏi tình trạng ôm đồm vi mô.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Thiết kế sơ đồ tổ chức, ma trận phân quyền RACI và cơ chế giao việc** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Công ty tăng trưởng từ 15 lên 50-150 nhân sự, xảy ra tình trạng đùn đẩy trách nhiệm hoặc nhiều người cùng làm một việc.
- Mọi quyết định lớn nhỏ đều phải chờ CEO duyệt, khiến CEO quá tải và bộ máy bị tắc nghẽn.
- Chuẩn bị tuyển dụng nhân sự quản lý cấp trung/C-level mới và cần bản mô tả vai trò, quyền hạn rõ ràng.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `ceo-org-chart-raci-delegation` để thực hiện: Thiết kế sơ đồ tổ chức, ma trận phân quyền RACI và cơ chế giao việc."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Thiết kế sơ đồ tổ chức, ma trận phân quyền RACI và cơ chế giao việc."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Thiết kế sơ đồ tổ chức, ma trận phân quyền RACI và cơ chế giao việc."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Nguyên lý thiết kế Accountability Chart (xây dựng ghế chức năng trước, đặt tên người vào ghế sau).
- Chuẩn ma trận phân quyền RACI (Responsible - Accountable - Consulted - Informed).
- Phân cấp thẩm quyền phê duyệt (Delegation of Authority - DoA) phù hợp Điều lệ công ty và Luật Doanh nghiệp 2020.

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Sơ đồ tổ chức & Danh sách nhân sự hiện tại** | Các phòng ban, số lượng nhân sự, các vị trí đang kiêm nhiệm nhiều vai trò. |
| **Danh mục quy trình & quyết định cốt lõi** | 20-30 đầu việc/quyết định quan trọng nhất (tuyển dụng, chi tiêu, giá bán, ký hợp đồng, duyệt sản phẩm...). |
| **Kế hoạch tăng trưởng 12-24 tháng** | Quy mô doanh thu và định biên nhân sự dự kiến để thiết kế sơ đồ đón đầu tương lai. |
| **Điểm nghẽn phê duyệt hiện tại** | Những loại quyết định nào đang dồn lên bàn CEO gây chậm trễ nhất. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Sơ đồ tổ chức & Danh sách nhân sự hiện tại": "<Các phòng ban, số lượng nhân sự, các vị trí đang>",
  "Danh mục quy trình & quyết định cốt lõi": "<20-30 đầu việc/quyết định quan trọng nhất (tuyển>",
  "Kế hoạch tăng trưởng 12-24 tháng": "<Quy mô doanh thu và định biên nhân sự dự kiến để>",
  "Điểm nghẽn phê duyệt hiện tại": "<Những loại quyết định nào đang dồn lên bàn CEO g>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Thiết kế Accountability Chart theo chức năng (Function-first)
  - Vẽ sơ đồ các 'chiếc ghế' chức năng bắt buộc (thường gồm 3 khối chính: Kinh doanh/Marketing, Vận hành/Sản phẩm, Tài chính/Hành chính) và 5 trách nhiệm cốt lõi (5 Bullets) của mỗi ghế.
  - Áp dụng quy tắc: ở giai đoạn đầu một người có thể ngồi 2 ghế, nhưng 1 ghế tuyệt đối không được giao cho 2 người cùng chịu trách nhiệm.

### Bước 2: Xây dựng Ma trận RACI cho các quy trình liên phòng ban
  - Liệt kê theo hàng dọc các quy trình/quyết định trọng yếu và theo hàng ngang các vị trí/ghế chức năng.
  - Điền các chữ cái R, A, C, I vào từng ô, kiểm tra nghiêm ngặt nguyên tắc mỗi hàng chỉ có duy nhất một chữ A (Accountable - người chịu trách nhiệm cuối cùng).

### Bước 3: Thiết lập Khung phân cấp thẩm quyền (DoA Matrix)
  - Quy định hạn mức phê duyệt tài chính, hợp đồng, tuyển dụng và chiết khấu cho từng cấp (Trưởng nhóm, Trưởng phòng, Giám đốc khối, CEO, HĐQT).
  - Xác định rõ ngưỡng nào cấp dưới được tự quyết (Inform sau), ngưỡng nào phải xin ý kiến (Consult) và ngưỡng nào bắt buộc trình ký.

### Bước 4: Đánh giá năng lực nhân sự và lộ trình chuyển giao (Delegate & Elevate)
  - Rà soát các việc CEO đang làm theo 4 nhóm: Giỏi & Thích, Giỏi & Không thích, Kém & Thích, Kém & Không thích; ưu tiên bàn giao ngay 2 nhóm sau.
  - Lập kế hoạch đào tạo, kèm cặp 30-60 ngày cho quản lý kế cận trước khi trao toàn quyền.

### Bước 5: Truyền thông nội bộ và thiết lập cơ chế kiểm soát hậu kiểm
  - Công bố sơ đồ tổ chức, ma trận RACI và bảng DoA toàn công ty để chấm dứt vùng xám trách nhiệm.
  - Thay thế việc kiểm duyệt từng bước bằng cơ chế báo cáo ngoại lệ (Exception Reporting) và kiểm tra định kỳ qua Scorecard.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Quy tắc 1-A (Single Point of Accountability): Mỗi hàng trong ma trận RACI chỉ được phép có ĐÚNG 01 chữ A.
- Tỷ lệ tầm kiểm soát (Span of Control): Mỗi cấp quản lý trực tiếp hiệu quả nhất khi quản lý từ 5 đến 9 nhân sự báo cáo trực tiếp.
- Nguyên tắc 70% của ủy quyền: Nếu nhân sự có thể làm đạt 70% chất lượng so với CEO, hãy giao việc ngay thay vì giữ lại tự làm.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Thiết kế sơ đồ tổ chức dựa trên nhân sự hiện có ('vẽ ghế theo người') thay vì theo nhu cầu vận hành tương lai.
- [!] Đặt 2 chữ A trên cùng một đầu việc ('đồng chịu trách nhiệm'), dẫn đến khi có sự cố không ai nhận trách nhiệm.
- [!] Ủy quyền nhưng vẫn can thiệp vào từng chi tiết nhỏ (micromanagement) hoặc thu hồi quyền ngay khi cấp dưới mắc lỗi đầu tiên.

### Checklist đầu ra bắt buộc
- [ ] Sơ đồ trách nhiệm (Accountability Chart) kèm 5 trách nhiệm cốt lõi cho mỗi vị trí.
- [ ] Ma trận phân quyền RACI cho 20-30 quy trình liên phòng ban trọng yếu.
- [ ] Bảng phân cấp thẩm quyền phê duyệt (Delegation of Authority - DoA) về tài chính và nhân sự.
- [ ] Kế hoạch bàn giao đầu việc cá nhân của CEO trong 60 ngày tới.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/ceo-org-chart-raci-delegation.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\ceo-org-chart-raci-delegation` (Windows) hoặc `~/.gemini/config/plugins/ceo-org-chart-raci-delegation` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/ceo-org-chart-raci-delegation/` vào `.agents/skills/ceo-org-chart-raci-delegation` hoặc `.claude/skills/ceo-org-chart-raci-delegation`.

### Cấu trúc tệp trong Repository
```text
ceo-org-chart-raci-delegation/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/ceo-org-chart-raci-delegation/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
