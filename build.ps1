# Biên dịch main.tex -> build/main.pdf bằng XeLaTeX (MiKTeX).
# Chạy 3 lần để mục lục và tham chiếu chéo đúng.
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot

$xelatex = (Get-Command xelatex -ErrorAction SilentlyContinue).Source
if (-not $xelatex) {
    $xelatex = Join-Path $env:LOCALAPPDATA 'Programs\MiKTeX\miktex\bin\x64\xelatex.exe'
}
if (-not (Test-Path $xelatex)) { throw 'Không tìm thấy xelatex. Cài MiKTeX: winget install MiKTeX.MiKTeX' }

New-Item -ItemType Directory -Force build | Out-Null
foreach ($figure in Get-ChildItem 'figures/diagrams/*.tex') {
    & $xelatex -interaction=nonstopmode -halt-on-error -output-directory=figures/diagrams $figure.FullName
    if ($LASTEXITCODE -ne 0) { throw "Lỗi vẽ hình $($figure.Name)" }
}
foreach ($pass in 1..3) {
    & $xelatex -interaction=nonstopmode -halt-on-error -output-directory=build main.tex
    if ($LASTEXITCODE -ne 0) { throw "XeLaTeX lỗi ở lần chạy $pass, xem build/main.log" }
}
Copy-Item build/main.pdf Stratus_Cloud_Report.pdf -Force
Write-Host "Đã tạo Stratus_Cloud_Report.pdf"
