<#
.SYNOPSIS
PowerShell runner for standalone skill repository ceo-org-chart-raci-delegation.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/ceo-org-chart-raci-delegation'
)

$ErrorActionPreference = 'Stop'
$SkillId = '479'
$SkillSlug = 'ceo-org-chart-raci-delegation'
$RepoUrl = 'https://github.com/vbc-official/ceo-org-chart-raci-delegation.git'

$RequiredInputs = @(
    @{ Field = 'Sơ đồ tổ chức & Danh sách nhân sự hiện tại'; Detail = 'Các phòng ban, số lượng nhân sự, các vị trí đang kiêm nhiệm nhiều vai trò.' },
    @{ Field = 'Danh mục quy trình & quyết định cốt lõi'; Detail = '20-30 đầu việc/quyết định quan trọng nhất (tuyển dụng, chi tiêu, giá bán, ký hợp đồng, duyệt sản phẩm...).' },
    @{ Field = 'Kế hoạch tăng trưởng 12-24 tháng'; Detail = 'Quy mô doanh thu và định biên nhân sự dự kiến để thiết kế sơ đồ đón đầu tương lai.' },
    @{ Field = 'Điểm nghẽn phê duyệt hiện tại'; Detail = 'Những loại quyết định nào đang dồn lên bàn CEO gây chậm trễ nhất.' }
)
$Checklist = @(
    'Sơ đồ trách nhiệm (Accountability Chart) kèm 5 trách nhiệm cốt lõi cho mỗi vị trí.',
    'Ma trận phân quyền RACI cho 20-30 quy trình liên phòng ban trọng yếu.',
    'Bảng phân cấp thẩm quyền phê duyệt (Delegation of Authority - DoA) về tài chính và nhân sự.',
    'Kế hoạch bàn giao đầu việc cá nhân của CEO trong 60 ngày tới.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Thiết kế sơ đồ tổ chức, ma trận phân quyền RACI và cơ chế giao việc'
            Category = 'Chiến lược CEO, Quản trị & Khởi nghiệp'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
