$ErrorActionPreference = "Stop"
$nsis = "${env:ProgramFiles(x86)}\NSIS\makensis.exe"
if (!(Test-Path $nsis)) {
    choco install nsis -y --no-progress
    if ($LASTEXITCODE) { throw 'NSIS installation failed' }
}
New-Item -ItemType Directory inputs/windows -Force | Out-Null
Copy-Item -Path "dist\*" -Destination "inputs\windows" -Force
Get-ChildItem inputs/windows
& $nsis /V2 distribution/windows/setup.nsi
if ($LASTEXITCODE) { throw 'Packaging failed' }
$dir = "$env:LOCALAPPDATA\Programs\aidesk"
if (Test-Path $dir) { throw 'Needs a clean Windows runner' }
$process = Start-Process dist/aidesk-Windows-x64.exe -ArgumentList '/S' -PassThru
if (!$process.WaitForExit(90000) -or $process.ExitCode -ne 0) { throw 'Install failed' }
if (!(Test-Path "$dir\data\config.ini")) { throw 'Portable settings missing' }
$status = & "$dir\aidesk.exe" --device-status | ConvertFrom-Json
Write-Output $status.data.server
if (!$status.ok -or !$status.data.self_hosted -or $status.data.server -notmatch 'desk\.16888\.work:443') { throw 'Unexpected server' }
Write-Output 'Installed binary verified the private server selection.'
