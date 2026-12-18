#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="479"
SKILL_SLUG="ceo-org-chart-raci-delegation"
REPO_URL="https://github.com/vbc-official/ceo-org-chart-raci-delegation.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Sơ đồ tổ chức & Danh sách nhân sự hiện tại" "Các phòng ban, số lượng nhân sự, các vị trí đang kiêm nhiệm nhiều vai trò."
  printf '  - %s: %s\n' "Danh mục quy trình & quyết định cốt lõi" "20-30 đầu việc/quyết định quan trọng nhất (tuyển dụng, chi tiêu, giá bán, ký hợp đồng, duyệt sản phẩm...)."
  printf '  - %s: %s\n' "Kế hoạch tăng trưởng 12-24 tháng" "Quy mô doanh thu và định biên nhân sự dự kiến để thiết kế sơ đồ đón đầu tương lai."
  printf '  - %s: %s\n' "Điểm nghẽn phê duyệt hiện tại" "Những loại quyết định nào đang dồn lên bàn CEO gây chậm trễ nhất."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Sơ đồ trách nhiệm (Accountability Chart) kèm 5 trách nhiệm cốt lõi cho mỗi vị trí."
  printf '%s\n' "2. [ ] Ma trận phân quyền RACI cho 20-30 quy trình liên phòng ban trọng yếu."
  printf '%s\n' "3. [ ] Bảng phân cấp thẩm quyền phê duyệt (Delegation of Authority - DoA) về tài chính và nhân sự."
  printf '%s\n' "4. [ ] Kế hoạch bàn giao đầu việc cá nhân của CEO trong 60 ngày tới."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Thiết kế Accountability Chart theo chức năng (Function-first)"
  printf '   - %s\n' "Vẽ sơ đồ các 'chiếc ghế' chức năng bắt buộc (thường gồm 3 khối chính: Kinh doanh/Marketing, Vận hành/Sản phẩm, Tài chính/Hành chính) và 5 trách nhiệm cốt lõi (5 Bullets) của mỗi ghế."
  printf '   - %s\n' "Áp dụng quy tắc: ở giai đoạn đầu một người có thể ngồi 2 ghế, nhưng 1 ghế tuyệt đối không được giao cho 2 người cùng chịu trách nhiệm."
  printf '%s\n' "2. Xây dựng Ma trận RACI cho các quy trình liên phòng ban"
  printf '   - %s\n' "Liệt kê theo hàng dọc các quy trình/quyết định trọng yếu và theo hàng ngang các vị trí/ghế chức năng."
  printf '   - %s\n' "Điền các chữ cái R, A, C, I vào từng ô, kiểm tra nghiêm ngặt nguyên tắc mỗi hàng chỉ có duy nhất một chữ A (Accountable - người chịu trách nhiệm cuối cùng)."
  printf '%s\n' "3. Thiết lập Khung phân cấp thẩm quyền (DoA Matrix)"
  printf '   - %s\n' "Quy định hạn mức phê duyệt tài chính, hợp đồng, tuyển dụng và chiết khấu cho từng cấp (Trưởng nhóm, Trưởng phòng, Giám đốc khối, CEO, HĐQT)."
  printf '   - %s\n' "Xác định rõ ngưỡng nào cấp dưới được tự quyết (Inform sau), ngưỡng nào phải xin ý kiến (Consult) và ngưỡng nào bắt buộc trình ký."
  printf '%s\n' "4. Đánh giá năng lực nhân sự và lộ trình chuyển giao (Delegate & Elevate)"
  printf '   - %s\n' "Rà soát các việc CEO đang làm theo 4 nhóm: Giỏi & Thích, Giỏi & Không thích, Kém & Thích, Kém & Không thích; ưu tiên bàn giao ngay 2 nhóm sau."
  printf '   - %s\n' "Lập kế hoạch đào tạo, kèm cặp 30-60 ngày cho quản lý kế cận trước khi trao toàn quyền."
  printf '%s\n' "5. Truyền thông nội bộ và thiết lập cơ chế kiểm soát hậu kiểm"
  printf '   - %s\n' "Công bố sơ đồ tổ chức, ma trận RACI và bảng DoA toàn công ty để chấm dứt vùng xám trách nhiệm."
  printf '   - %s\n' "Thay thế việc kiểm duyệt từng bước bằng cơ chế báo cáo ngoại lệ (Exception Reporting) và kiểm tra định kỳ qua Scorecard."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Quy tắc 1-A (Single Point of Accountability): Mỗi hàng trong ma trận RACI chỉ được phép có ĐÚNG 01 chữ A."
  printf '  * %s\n' "Tỷ lệ tầm kiểm soát (Span of Control): Mỗi cấp quản lý trực tiếp hiệu quả nhất khi quản lý từ 5 đến 9 nhân sự báo cáo trực tiếp."
  printf '  * %s\n' "Nguyên tắc 70% của ủy quyền: Nếu nhân sự có thể làm đạt 70% chất lượng so với CEO, hãy giao việc ngay thay vì giữ lại tự làm."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
