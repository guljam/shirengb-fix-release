@echo off
setlocal DisableDelayedExpansion
title Shiren GB patcher
set "SGB_BAT=%~f0"
set "SGB_ROM=%~1"
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -Command "$t=[IO.File]::ReadAllText($env:SGB_BAT,[Text.Encoding]::UTF8); & ([scriptblock]::Create($t.Substring($t.LastIndexOf('#PS#'))))"
set "SGB_RC=%errorlevel%"
rem 0 = done, 2 = stopped with a message; both already printed the "press any key" line in the chosen language
if "%SGB_RC%"=="0" goto quiet
if "%SGB_RC%"=="2" goto quiet
echo.
pause
exit /b %SGB_RC%
:quiet
pause >nul
exit /b %SGB_RC%
#PS#
$ErrorActionPreference = 'Stop'
$origSha = '920ef94c05ac741047a266cb1668c881eab2937c'
$fixSha  = 'ab1f571c0246c7ad5379368a708094196d418e0e'
$romSize = 524288
# 바뀐 부분만 담은 IPS 패치(base64). 롬 자체는 들어 있지 않음
$ips = [Convert]::FromBase64String(@'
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
'@)

function Get-Sha1([byte[]]$data) {
    $sha = [Security.Cryptography.SHA1]::Create()
    [BitConverter]::ToString($sha.ComputeHash($data)).Replace('-', '').ToLower()
}
# 화면 문구. {0}, {1}은 값이 들어갈 자리
$texts = @{
    en = @{
        title    = 'Shiren the Wanderer GB: Monster of Moonlight Village - bug fix / speed-up patch'
        ask      = 'Drag the original ROM file onto this window (or type its path) and press Enter.'
        prompt   = 'ROM file'
        noFile   = 'No ROM file was given.'
        missing  = 'File not found: {0}'
        source   = 'Source: {0}'
        size     = 'This is not the original ROM. A .gb file of exactly {0} bytes is required (extract archives first).'
        already  = 'This ROM already has this patch applied.'
        wrong    = "This is not the original ROM. It is a different ROM or already has another patch applied.`n  Required SHA1:  {0}`n  This file SHA1: {1}"
        broken   = 'The patched result is not correct, so nothing was saved. The patcher file may be damaged; please download it again.'
        folder   = 'Cannot save because a folder with the same name exists: {0}'
        exists   = 'File already exists: {0}'
        replace  = 'Overwrite it? (y/N)'
        cancel   = 'Cancelled.'
        done     = 'Done: {0}'
        failed   = 'Error: {0}'
        anyKey   = 'Press any key to close this window.'
    }
    ja = @{
        title    = '風来のシレンGB 月影村の怪物 - バグ修正 / 高速化パッチ'
        ask      = '元のROMファイルをこのウィンドウにドラッグ＆ドロップするか、パスを入力してEnterキーを押してください。'
        prompt   = 'ROMファイル'
        noFile   = 'ROMファイルが指定されていません。'
        missing  = 'ファイルが見つかりません: {0}'
        source   = '元のROM: {0}'
        size     = '元のROMではありません。サイズが {0} バイトの .gb ファイルが必要です（圧縮ファイルは先に展開してください）。'
        already  = 'このROMにはすでにこのパッチが適用されています。'
        wrong    = "元のROMではありません。別のROMか、ほかのパッチが適用されています。`n  必要なSHA1: {0}`n  このファイルのSHA1: {1}"
        broken   = 'パッチの結果が正しくないため、保存しませんでした。パッチファイルが壊れている可能性があります。もう一度ダウンロードしてください。'
        folder   = '同じ名前のフォルダーがあるため保存できません: {0}'
        exists   = 'ファイルがすでに存在します: {0}'
        replace  = '上書きしますか? (y/N)'
        cancel   = 'キャンセルしました。'
        done     = '完了: {0}'
        failed   = 'エラー: {0}'
        anyKey   = '何かキーを押すとウィンドウを閉じます。'
    }
    ko = @{
        title    = '풍래의 시렌 GB 월영촌의 괴물 - 버그 수정 / 속도 개선 패치'
        ask      = '순정 롬 파일을 이 창에 끌어다 놓거나 경로를 입력한 뒤 Enter를 누르세요.'
        prompt   = '롬 파일'
        noFile   = '롬 파일을 지정하지 않았습니다.'
        missing  = '파일을 찾을 수 없습니다: {0}'
        source   = '원본: {0}'
        size     = '순정 롬이 아닙니다. 크기가 {0} 바이트인 .gb 파일이 필요합니다(압축 파일은 먼저 푸세요).'
        already  = '이미 이 패치가 적용된 롬입니다.'
        wrong    = "순정 롬이 아닙니다. 다른 패치가 적용되었거나 다른 롬입니다.`n  필요한 SHA1: {0}`n  이 파일 SHA1: {1}"
        broken   = '패치 결과가 올바르지 않아 저장하지 않았습니다. 패치 파일이 손상된 것 같으니 다시 받으세요.'
        folder   = '같은 이름의 폴더가 있어 저장할 수 없습니다: {0}'
        exists   = '이미 있는 파일입니다: {0}'
        replace  = '덮어쓸까요? (y/N)'
        cancel   = '취소했습니다.'
        done     = '완료: {0}'
        failed   = '오류: {0}'
        anyKey   = '아무 키나 누르면 창이 닫힙니다.'
    }
}
function Close-Patch([int]$code) {
    Write-Host ''
    Write-Host $t.anyKey
    exit $code
}
function Stop-Patch([string]$message) {
    Write-Host $message -ForegroundColor Red
    Close-Patch 2
}

# 언어 선택. 그냥 Enter를 누르면 Windows 표시 언어(셋 중에 없으면 영어)
$codes = 'en', 'ja', 'ko'
# 콘솔이 UTF-8(65001) 등이면 Get-UICulture가 영어로 바뀌어 나오므로 설치 언어도 본다
$default = 1
foreach ($culture in [Globalization.CultureInfo]::InstalledUICulture, (Get-UICulture)) {
    $index = [Array]::IndexOf($codes, $culture.TwoLetterISOLanguageName)
    if ($index -gt 0) { $default = $index + 1 }
}
Write-Host '  1. English'
Write-Host '  2. 日本語 (Japanese)'
Write-Host '  3. 한국어 (Korean)'
Write-Host ''
do {
    $answer = "$(Read-Host "Language / 言語 / 언어 (1-3) [$default]")".Trim()
    if (-not $answer) { $answer = "$default" }
} until ($answer -match '^[1-3]$')
$t = $texts[$codes[[int]$answer - 1]]
Write-Host ''

try {
    Write-Host $t.title
    Write-Host ''
    $path = $env:SGB_ROM
    if (-not $path) {
        Write-Host $t.ask
        $path = Read-Host $t.prompt
    }
    $path = "$path".Trim().Trim('"')
    if (-not $path) { Stop-Patch $t.noFile }
    $path = [IO.Path]::GetFullPath($path)
    if (-not [IO.File]::Exists($path)) { Stop-Patch ($t.missing -f $path) }
    Write-Host ($t.source -f $path)

    if ((New-Object IO.FileInfo $path).Length -ne $romSize) { Stop-Patch ($t.size -f $romSize) }
    $rom = [IO.File]::ReadAllBytes($path)
    $sha = Get-Sha1 $rom
    if ($sha -eq $fixSha) { Stop-Patch $t.already }
    if ($sha -ne $origSha) { Stop-Patch ($t.wrong -f $origSha, $sha) }

    $k = 5
    while ($true) {
        $offset = $ips[$k] * 65536 + $ips[$k + 1] * 256 + $ips[$k + 2]
        if ($offset -eq 0x454F46) { break }
        $count = $ips[$k + 3] * 256 + $ips[$k + 4]
        [Array]::Copy($ips, $k + 5, $rom, $offset, $count)
        $k += 5 + $count
    }
    if ((Get-Sha1 $rom) -ne $fixSha) { Stop-Patch $t.broken }

    $name = [IO.Path]::GetFileNameWithoutExtension($path) + '_patched' + [IO.Path]::GetExtension($path)
    $out = [IO.Path]::Combine([IO.Path]::GetDirectoryName($path), $name)
    if ([IO.Directory]::Exists($out)) { Stop-Patch ($t.folder -f $out) }
    if ([IO.File]::Exists($out)) {
        Write-Host ($t.exists -f $out) -ForegroundColor Yellow
        if ((Read-Host $t.replace) -ne 'y') { Stop-Patch $t.cancel }
    }
    [IO.File]::WriteAllBytes($out, $rom)
    Write-Host ($t.done -f $out) -ForegroundColor Green
    Close-Patch 0
} catch {
    Stop-Patch ($t.failed -f $_.Exception.Message)
}
