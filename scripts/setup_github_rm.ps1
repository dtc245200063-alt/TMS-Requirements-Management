<#
.SYNOPSIS
    Tự động tạo Labels và đẩy toàn bộ 42 yêu cầu (NEED, FEAT, UC, SUPL) từ data/TMS_Requirements.csv lên GitHub Issues.
.EXAMPLE
    .\scripts\setup_github_rm.ps1 -Owner "your-github-username" -Repo "TMS-Requirements-Management" -Token "ghp_xxx"
#>
param(
    [Parameter(Mandatory=$true)][string]$Owner,
    [Parameter(Mandatory=$true)][string]$Repo,
    [Parameter(Mandatory=$true)][string]$Token
)

$headers = @{
    Authorization = "Bearer $Token"
    Accept        = "application/vnd.github+json"
    "X-GitHub-Api-Version" = "2022-11-28"
}
$baseUrl = "https://api.github.com/repos/$Owner/$Repo"

$labels = @(
    @{ name="type:need"; color="0E8A16"; description="Stakeholder Need" },
    @{ name="type:feat"; color="1D76DB"; description="System Feature" },
    @{ name="type:uc"; color="5319E7"; description="Use Case" },
    @{ name="type:supl"; color="D93F0B"; description="Supplementary / Non-functional Requirement" },
    @{ name="type:change-request"; color="B60205"; description="Change Request" },
    @{ name="priority:critical"; color="B60205"; description="Critical Priority" },
    @{ name="priority:high"; color="D93F0B"; description="High Priority" },
    @{ name="priority:medium"; color="FBCA04"; description="Medium Priority" },
    @{ name="status:approved"; color="0E8A16"; description="Approved / Baselined" },
    @{ name="status:proposed"; color="C2E0C6"; description="Proposed" }
)

Write-Host "1. Đang tạo Labels trên $Owner/$Repo..." -ForegroundColor Cyan
foreach ($lbl in $labels) {
    try {
        $body = $lbl | ConvertTo-Json -Compress
        Invoke-RestMethod -Uri "$baseUrl/labels" -Method Post -Headers $headers -Body ([System.Text.Encoding]::UTF8.GetBytes($body)) -ContentType "application/json; charset=utf-8" | Out-Null
        Write-Host "  + Tạo label: $($lbl.name)" -ForegroundColor Green
    } catch {
        Write-Host "  ~ Label '$($lbl.name)' đã tồn tại hoặc bỏ qua." -ForegroundColor DarkGray
    }
}

Write-Host "2. Đang import 42 Issues từ data/TMS_Requirements.csv..." -ForegroundColor Cyan
$csvPath = Join-Path $PSScriptRoot "..\data\TMS_Requirements.csv"
$rows = Import-Csv -Path $csvPath -Encoding UTF8

foreach ($r in $rows) {
    $typeLabel = "type:" + $r.Type.ToLower()
    $prioLabel = "priority:" + $r.Priority.ToLower()
    $statLabel = "status:" + $r.Status.ToLower()

    $title = "[$($r.ID)] $($r.Title)"
    $issueBody = @"
**Mã yêu cầu:** ``$($r.ID)``
**Loại:** $($r.Type)
**Nguồn gốc / Liên kết (Origin / Parent):** $($r.Origin_Or_Parent)
**Mức độ ưu tiên:** $($r.Priority)
**Trạng thái:** $($r.Status)
**Phân loại / Release:** $($r.Release_Or_Category)
**Người phụ trách / Actor:** $($r.Owner_Or_Actor)

### Mô tả chi tiết
$($r.Description)
"@
    $payload = @{
        title  = $title
        body   = $issueBody
        labels = @($typeLabel, $prioLabel, $statLabel)
    } | ConvertTo-Json -Depth 4 -Compress

    $res = Invoke-RestMethod -Uri "$baseUrl/issues" -Method Post -Headers $headers -Body ([System.Text.Encoding]::UTF8.GetBytes($payload)) -ContentType "application/json; charset=utf-8"
    Write-Host "  + Created Issue #$($res.number): $title" -ForegroundColor Green
    Start-Sleep -Milliseconds 350
}

Write-Host "Hoàn tất thiết lập hệ thống RM trên GitHub!" -ForegroundColor Cyan
