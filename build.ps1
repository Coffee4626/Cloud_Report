# Biên dịch main.tex -> build/main.pdf bằng XeLaTeX (MiKTeX).
# Chạy 2 lần để mục lục và tham chiếu chéo đúng.
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot

$xelatex = (Get-Command xelatex -ErrorAction SilentlyContinue).Source
if (-not $xelatex) {
    $xelatex = Join-Path $env:LOCALAPPDATA 'Programs\MiKTeX\miktex\bin\x64\xelatex.exe'
}
if (-not (Test-Path $xelatex)) { throw 'Không tìm thấy xelatex. Cài MiKTeX: winget install MiKTeX.MiKTeX' }

New-Item -ItemType Directory -Force build | Out-Null
foreach ($pass in 1..2) {
    & $xelatex -interaction=nonstopmode -halt-on-error -output-directory=build main.tex
    if ($LASTEXITCODE -ne 0) { throw "XeLaTeX lỗi ở lần chạy $pass, xem build/main.log" }
}
Write-Host "Đã tạo build/main.pdf"
