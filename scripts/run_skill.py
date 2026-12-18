#!/usr/bin/env python3
"""Python runner and input validator for ceo-org-chart-raci-delegation."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "479",
  "slug": "ceo-org-chart-raci-delegation",
  "title": "Thiết kế sơ đồ tổ chức, ma trận phân quyền RACI và cơ chế giao việc",
  "description": "Xây dựng cấu trúc tổ chức theo chức năng (Accountability Chart), phân định rạch ròi trách nhiệm bằng ma trận RACI và thiết lập khung ủy quyền theo cấp bậc để CEO thoát khỏi tình trạng ôm đồm vi mô.",
  "category": "Chiến lược CEO, Quản trị & Khởi nghiệp",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Sơ đồ tổ chức & Danh sách nhân sự hiện tại",
      "detail": "Các phòng ban, số lượng nhân sự, các vị trí đang kiêm nhiệm nhiều vai trò."
    },
    {
      "field": "Danh mục quy trình & quyết định cốt lõi",
      "detail": "20-30 đầu việc/quyết định quan trọng nhất (tuyển dụng, chi tiêu, giá bán, ký hợp đồng, duyệt sản phẩm...)."
    },
    {
      "field": "Kế hoạch tăng trưởng 12-24 tháng",
      "detail": "Quy mô doanh thu và định biên nhân sự dự kiến để thiết kế sơ đồ đón đầu tương lai."
    },
    {
      "field": "Điểm nghẽn phê duyệt hiện tại",
      "detail": "Những loại quyết định nào đang dồn lên bàn CEO gây chậm trễ nhất."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Thiết kế Accountability Chart theo chức năng (Function-first)",
      "actions": [
        "Vẽ sơ đồ các 'chiếc ghế' chức năng bắt buộc (thường gồm 3 khối chính: Kinh doanh/Marketing, Vận hành/Sản phẩm, Tài chính/Hành chính) và 5 trách nhiệm cốt lõi (5 Bullets) của mỗi ghế.",
        "Áp dụng quy tắc: ở giai đoạn đầu một người có thể ngồi 2 ghế, nhưng 1 ghế tuyệt đối không được giao cho 2 người cùng chịu trách nhiệm."
      ]
    },
    {
      "stepTitle": "Xây dựng Ma trận RACI cho các quy trình liên phòng ban",
      "actions": [
        "Liệt kê theo hàng dọc các quy trình/quyết định trọng yếu và theo hàng ngang các vị trí/ghế chức năng.",
        "Điền các chữ cái R, A, C, I vào từng ô, kiểm tra nghiêm ngặt nguyên tắc mỗi hàng chỉ có duy nhất một chữ A (Accountable - người chịu trách nhiệm cuối cùng)."
      ]
    },
    {
      "stepTitle": "Thiết lập Khung phân cấp thẩm quyền (DoA Matrix)",
      "actions": [
        "Quy định hạn mức phê duyệt tài chính, hợp đồng, tuyển dụng và chiết khấu cho từng cấp (Trưởng nhóm, Trưởng phòng, Giám đốc khối, CEO, HĐQT).",
        "Xác định rõ ngưỡng nào cấp dưới được tự quyết (Inform sau), ngưỡng nào phải xin ý kiến (Consult) và ngưỡng nào bắt buộc trình ký."
      ]
    },
    {
      "stepTitle": "Đánh giá năng lực nhân sự và lộ trình chuyển giao (Delegate & Elevate)",
      "actions": [
        "Rà soát các việc CEO đang làm theo 4 nhóm: Giỏi & Thích, Giỏi & Không thích, Kém & Thích, Kém & Không thích; ưu tiên bàn giao ngay 2 nhóm sau.",
        "Lập kế hoạch đào tạo, kèm cặp 30-60 ngày cho quản lý kế cận trước khi trao toàn quyền."
      ]
    },
    {
      "stepTitle": "Truyền thông nội bộ và thiết lập cơ chế kiểm soát hậu kiểm",
      "actions": [
        "Công bố sơ đồ tổ chức, ma trận RACI và bảng DoA toàn công ty để chấm dứt vùng xám trách nhiệm.",
        "Thay thế việc kiểm duyệt từng bước bằng cơ chế báo cáo ngoại lệ (Exception Reporting) và kiểm tra định kỳ qua Scorecard."
      ]
    }
  ],
  "rules": [
    "Quy tắc 1-A (Single Point of Accountability): Mỗi hàng trong ma trận RACI chỉ được phép có ĐÚNG 01 chữ A.",
    "Tỷ lệ tầm kiểm soát (Span of Control): Mỗi cấp quản lý trực tiếp hiệu quả nhất khi quản lý từ 5 đến 9 nhân sự báo cáo trực tiếp.",
    "Nguyên tắc 70% của ủy quyền: Nếu nhân sự có thể làm đạt 70% chất lượng so với CEO, hãy giao việc ngay thay vì giữ lại tự làm."
  ],
  "pitfalls": [
    "Thiết kế sơ đồ tổ chức dựa trên nhân sự hiện có ('vẽ ghế theo người') thay vì theo nhu cầu vận hành tương lai.",
    "Đặt 2 chữ A trên cùng một đầu việc ('đồng chịu trách nhiệm'), dẫn đến khi có sự cố không ai nhận trách nhiệm.",
    "Ủy quyền nhưng vẫn can thiệp vào từng chi tiết nhỏ (micromanagement) hoặc thu hồi quyền ngay khi cấp dưới mắc lỗi đầu tiên."
  ],
  "checklist": [
    "Sơ đồ trách nhiệm (Accountability Chart) kèm 5 trách nhiệm cốt lõi cho mỗi vị trí.",
    "Ma trận phân quyền RACI cho 20-30 quy trình liên phòng ban trọng yếu.",
    "Bảng phân cấp thẩm quyền phê duyệt (Delegation of Authority - DoA) về tài chính và nhân sự.",
    "Kế hoạch bàn giao đầu việc cá nhân của CEO trong 60 ngày tới."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
