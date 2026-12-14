# Gemini 호출: agy 실행, 호출 전후 파일 비교, 도구 기록과 결과 출력.
param(
    [Parameter(Mandatory)][string]$Prompt,
    [Parameter(Mandatory)][ValidatePattern('^gemini-\d')][string]$Model,
    [string]$OutDir,            # 파일 요청에서만. 비우면 현재 폴더(답만 받는 요청).
    [string[]]$AddDir,          # 현재 폴더 밖의 입력 파일이 있는 폴더
    [string]$Timeout = '9m'
)
[Console]::OutputEncoding = [Text.Encoding]::UTF8

$agy = (Get-Command agy -ErrorAction SilentlyContinue).Source
if (-not $agy) { $agy = "$env:LOCALAPPDATA\agy\bin\agy.exe" }

$src = (Get-Location).ProviderPath
$out = $src
$add = @()
$p = $Prompt
if ($OutDir) {
    $reason = & "$PSScriptRoot\check-folder.ps1" -OutDir $OutDir
    if ($reason) { throw $reason }
    $out = (New-Item -ItemType Directory -Force $OutDir -ErrorAction Stop).FullName
    $add = '--add-dir', $src
    $p += "`n`n결과 파일은 $out 안에만 만든다. $src 의 파일은 읽기만 한다."
}
foreach ($d in $AddDir) { $add += '--add-dir', $d }
if ($PSVersionTable.PSVersion -lt [version]'7.3') { $p = $p -replace '"', '\"' }   # 구버전은 큰따옴표가 사라진다

function Get-Snap {
    $h = @{}
    Get-ChildItem -LiteralPath (@($out, $src) | Select-Object -Unique) -Recurse -File -Force |
        Where-Object { $_.FullName -notmatch '\\(\.git|node_modules)\\' } |
        ForEach-Object { $h[$_.FullName] = "$($_.LastWriteTimeUtc.Ticks)|$($_.Length)" }
    $h
}

$before = Get-Snap
Push-Location -LiteralPath $out
try {
    $ev = & $agy -p $p --model $Model @add --output-format stream-json --print-timeout $Timeout | ForEach-Object { $_ | ConvertFrom-Json }
    "exit=$LASTEXITCODE"
} finally { Pop-Location }
$after = Get-Snap

"[저장 폴더] $out"
"[추가]"; $after.Keys | Where-Object { -not $before.ContainsKey($_) }
"[수정]"; $after.Keys | Where-Object { $before.ContainsKey($_) -and $before[$_] -ne $after[$_] }
"[삭제]"; $before.Keys | Where-Object { -not $after.ContainsKey($_) }
$tools = $ev | ForEach-Object { $_.step_update } | Where-Object { $_.tool_info -and $_.state -ne 'ACTIVE' }
"[도구가 쓴 경로]"; $tools | Where-Object { $_.state -eq 'DONE' -and $_.tool_name -match 'write|edit|replace|sed|image' } | ForEach-Object { $_.tool_info.parameters.Path }
"[실행한 명령]"; $tools | Where-Object { $_.state -eq 'DONE' -and $_.tool_name -eq 'run_command' } | ForEach-Object { $_.tool_info.parameters.CommandLine }
"[실패·거부된 작업]"; $tools | Where-Object { $_.state -eq 'ERROR' } | ForEach-Object { "$($_.tool_name): $($_.tool_info.error.message)" }
$r = ($ev | Where-Object { $_.event -eq 'result' } | Select-Object -Last 1).result
$f = "$env:TEMP\ask-gemini-response-$(Get-Date -Format yyyyMMdd-HHmmss).md"
$r.response | Set-Content -LiteralPath $f -Encoding utf8
$r | ConvertTo-Json -Depth 6
"응답 파일: $f"
exit 0   # agy의 종료 코드는 위의 exit= 줄로 알린다
