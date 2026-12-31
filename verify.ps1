# 核對這個資料夾裡的檔案和 checksums.txt 的 SHA-256 是否一致。
# 用法：把下載的 exe 和 checksums.txt 放在同一個資料夾，然後執行
#   powershell -ExecutionPolicy Bypass -File .\verify.ps1
#
# 這支腳本只讀取檔案、計算雜湊並比對，不會連線、不會改動任何東西。

$ErrorActionPreference = 'Stop'
$dir = Split-Path -Parent $MyInvocation.MyCommand.Path
$list = Join-Path $dir 'checksums.txt'

if (-not (Test-Path $list)) {
    Write-Host "找不到 checksums.txt，請和 exe 放在同一個資料夾。" -ForegroundColor Yellow
    exit 2
}

$allOk = $true
foreach ($line in Get-Content $list) {
    $t = $line.Trim()
    if ($t -eq '' -or $t.StartsWith('#')) { continue }
    # 格式： <sha256>  <檔名>
    $parts = $t -split '\s+', 2
    if ($parts.Count -lt 2) { continue }
    $want = $parts[0].ToLower()
    $name = $parts[1].TrimStart('*').Trim()
    $file = Join-Path $dir $name
    if (-not (Test-Path $file)) {
        Write-Host ("[略過] {0}（這個資料夾沒有這個檔案）" -f $name) -ForegroundColor DarkGray
        continue
    }
    $got = (Get-FileHash $file -Algorithm SHA256).Hash.ToLower()
    if ($got -eq $want) {
        Write-Host ("[OK]   {0}" -f $name) -ForegroundColor Green
    } else {
        Write-Host ("[不符] {0}" -f $name) -ForegroundColor Red
        Write-Host ("       應為 {0}" -f $want)
        Write-Host ("       實為 {0}" -f $got)
        $allOk = $false
    }
}

if ($allOk) {
    Write-Host "`n全部通過：檔案和發佈的一致。" -ForegroundColor Green
    exit 0
} else {
    Write-Host "`n有檔案對不上，請不要執行，重新從 Releases 下載。" -ForegroundColor Red
    exit 1
}
