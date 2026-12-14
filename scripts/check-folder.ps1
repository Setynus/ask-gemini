# 저장 폴더 검사. 쓸 수 없으면 이유를 출력하고, 쓸 수 있으면 아무것도 출력하지 않는다.
param([Parameter(Mandatory)][string]$OutDir)
[Console]::OutputEncoding = [Text.Encoding]::UTF8
$ErrorActionPreference = 'Continue'   # 5.1은 Stop이면 git의 stderr에서 멈춘다

function Get-Full([string]$p) {
    [IO.Path]::GetFullPath($ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($p)).TrimEnd('\') + '\'
}
$src = Get-Full (Get-Location).ProviderPath
$out = Get-Full $OutDir
$ignoreCase = [StringComparison]::OrdinalIgnoreCase

if ($out.StartsWith($src, $ignoreCase)) { "현재 폴더이거나 그 안이다: $out"; return }
if ($src.StartsWith($out, $ignoreCase)) { "현재 폴더를 포함하는 상위 폴더다: $out"; return }

$dir = $out.TrimEnd('\')
while ($dir -and -not (Test-Path -LiteralPath $dir -PathType Container)) { $dir = Split-Path $dir -Parent }
if ($dir -and (Get-Command git -ErrorAction SilentlyContinue)) {
    if ((git -C "$dir\." rev-parse --is-inside-work-tree 2>$null) -eq 'true') { "git 저장소 안이다: $out" }
    $global:LASTEXITCODE = 0   # 저장소가 아닐 때의 128이 도구 오류로 보이지 않게 한다
}
