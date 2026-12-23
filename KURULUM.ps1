$ErrorActionPreference = 'Stop'
Write-Host 'FLOP Operator 0.2.0 - Kurulum' -ForegroundColor Cyan
$node = node --version
if ($LASTEXITCODE -ne 0) { throw 'Node.js bulunamadi. Node.js 20 veya uzeri kurun.' }
$major = [int]($node -replace '^v(\d+)\..*$', '$1')
if ($major -lt 20) { throw "Node.js 20+ gerekli. Bulunan: $node" }
npm install
if ($LASTEXITCODE -ne 0) { throw 'npm install basarisiz.' }
npm run check
if ($LASTEXITCODE -ne 0) { throw 'Kod kontrolu basarisiz.' }
Write-Host 'Kurulum tamamlandi. Komutlar icin README.md dosyasina bakin.' -ForegroundColor Green
