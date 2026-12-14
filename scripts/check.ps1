# 준비 점검. -ModelOnly: agy 설정의 현재 모델 표시 이름만 읽는다(읽기 전용).
param([switch]$ModelOnly)
[Console]::OutputEncoding = [Text.Encoding]::UTF8

$settings = "$env:USERPROFILE\.gemini\antigravity-cli\settings.json"
if ($ModelOnly) { (Get-Content -LiteralPath $settings -Raw | ConvertFrom-Json).model; exit 0 }

$agy = (Get-Command agy -ErrorAction SilentlyContinue).Source
if (-not $agy) { $agy = "$env:LOCALAPPDATA\agy\bin\agy.exe" }
if (-not (Test-Path -LiteralPath $agy)) { "[미설치] $agy"; exit 0 }
"[agy] $agy"
"[모델]"; & $agy models
"[사용량]"; & $agy usage
