# Runs the tests of tigr_xxhash from a clean checkout.
# Usage: powershell -NoProfile -ExecutionPolicy Bypass -File tests\run_tests.ps1 [-Daomai PATH]
# test_xxhash.tg takes the golden vector file as its argument.
param([string]$Daomai = 'daomai')
$root = Split-Path $PSScriptRoot -Parent
$out = Join-Path ([IO.Path]::GetTempPath()) ('tigr_xxhash-tests-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory $out | Out-Null
$failed = 0

$exe = Join-Path $out 'test_xxhash.exe'
& $Daomai build (Join-Path $PSScriptRoot 'test_xxhash.tg') --path $root -o $exe
if ($LASTEXITCODE -ne 0) { Write-Host 'FAILED test_xxhash (build)'; $failed++ }
else {
    & $exe (Join-Path $PSScriptRoot 'golden.txt')
    if ($LASTEXITCODE -ne 0) { Write-Host "FAILED test_xxhash (exit $LASTEXITCODE)"; $failed++ }
}

Remove-Item -Recurse -Force $out
if ($failed -gt 0) { Write-Host "FAILED: $failed test file(s)"; exit 1 }
Write-Host 'ALL TEST FILES PASSED'
exit 0
