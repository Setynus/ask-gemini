# 고치기 요청: 대상 파일을 저장 폴더에 복사한다. 현재 폴더 안의 파일은 상대 경로를 유지한다.
# 저장 폴더에 이미 있는 파일은 덮어쓰기 전에 %TEMP%에 백업한다. 원본은 읽기만 한다.
param(
    [Parameter(Mandatory)][string]$OutDir,
    [Parameter(Mandatory)][string[]]$Files
)
$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = [Text.Encoding]::UTF8

$reason = & "$PSScriptRoot\check-folder.ps1" -OutDir $OutDir
if ($reason) { throw $reason }

$src = (Get-Location).ProviderPath.TrimEnd('\') + '\'
$out = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($OutDir)

# 아무것도 쓰기 전에 대상 전체를 검사한다.
$plan = [ordered]@{}
foreach ($f in $Files) {
    $item = Get-Item -LiteralPath $f
    if ($item.PSIsContainer) { throw "폴더는 복사하지 않는다. 파일을 하나씩 지정한다: $f" }
    $rel = if ($item.FullName.StartsWith($src, [StringComparison]::OrdinalIgnoreCase)) {
        $item.FullName.Substring($src.Length)
    } else { $item.Name }
    $dest = Join-Path $out $rel
    if ($plan.Contains($dest)) { throw "저장 위치가 겹친다: $($plan[$dest]) / $($item.FullName)" }
    $plan[$dest] = $item.FullName
}

$backup = "$env:TEMP\ask-gemini-backup-$(Get-Date -Format yyyyMMdd-HHmmss-fff)"
foreach ($dest in $plan.Keys) {
    if (Test-Path -LiteralPath $dest) {
        $b = Join-Path $backup $dest.Substring($out.TrimEnd('\').Length + 1)
        $null = New-Item -ItemType Directory -Force (Split-Path $b -Parent)
        Copy-Item -LiteralPath $dest -Destination $b
        "[백업] $b"
    }
    $null = New-Item -ItemType Directory -Force (Split-Path $dest -Parent)
    Copy-Item -LiteralPath $plan[$dest] -Destination $dest -Force
    "[복사본] $dest"
}
