import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
