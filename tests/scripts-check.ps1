# agy 없이 실행하는 점검: 저장 폴더 검사와 복사본 만들기. %TEMP%에 임시 폴더를 만들고 지운다.
$ErrorActionPreference = 'Stop'
$scripts = Join-Path (Split-Path $PSScriptRoot -Parent) 'scripts'
$t = Join-Path $env:TEMP "ask-gemini-test-$([guid]::NewGuid().ToString('N'))"
function Assert($ok, $name) { if (-not $ok) { throw "실패: $name" }; "통과: $name" }

$null = New-Item -ItemType Directory "$t\work dir\sub", "$t\work dir2"
Set-Content -LiteralPath "$t\work dir\sub\a.txt" '원본' -Encoding utf8
Push-Location -LiteralPath "$t\work dir"
try {
    $check = "$scripts\check-folder.ps1"
    Assert (& $check -OutDir "$t\work dir") '현재 폴더 거절'
    Assert (& $check -OutDir "$t\WORK DIR\new") '현재 폴더 안 거절(대소문자 무시)'
    Assert (& $check -OutDir $t) '상위 폴더 거절'
    Assert (& $check -OutDir $PSScriptRoot) 'git 저장소 안 거절'
    Assert (-not (& $check -OutDir "$t\work dir2\아직 없음")) '이름 앞부분만 같은 폴더 허용'

    $edit = "$scripts\prepare-edit.ps1"
    $null = & $edit -OutDir "$t\out" -Files 'sub\a.txt'
    Assert ((Get-Content -LiteralPath "$t\out\sub\a.txt" -Encoding utf8) -eq '원본') '상대 경로를 유지해 복사'
    Set-Content -LiteralPath "$t\out\sub\a.txt" '이전 결과' -Encoding utf8
    $msg = & $edit -OutDir "$t\out" -Files 'sub\a.txt'
    $bak = ($msg -match '^\[백업\] ')[0] -replace '^\[백업\] ', ''
    Assert ((Get-Content -LiteralPath $bak -Encoding utf8) -eq '이전 결과') '덮어쓰기 전에 백업'
    Remove-Item -LiteralPath (Split-Path (Split-Path $bak -Parent) -Parent) -Recurse -Force
    $threw = $false; try { & $edit -OutDir "$t\work dir" -Files 'sub\a.txt' } catch { $threw = $true }
    Assert $threw '거절된 폴더에는 복사하지 않음'
}
finally {
    Pop-Location
    Remove-Item -LiteralPath $t -Recurse -Force
}
