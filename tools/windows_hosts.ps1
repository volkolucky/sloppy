param([ValidateSet('Install','Remove')] [string]$Action = 'Install')
$ErrorActionPreference = 'Stop'
$admin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $admin) {
  $arguments = '-NoProfile -ExecutionPolicy Bypass -File "' + $PSCommandPath + '" -Action ' + $Action
  Write-Host 'Windows will request administrator approval to edit the local hosts file.'
  $process = Start-Process powershell.exe -ArgumentList $arguments -Verb RunAs -Wait -PassThru
  exit $process.ExitCode
}
$root = Split-Path -Parent (Split-Path -Parent $PSCommandPath)
$config = Join-Path $root 'sloppy.cfg'
$line = Get-Content $config | Where-Object { $_ -match '^hosts=' } | Select-Object -First 1
if (-not $line) { throw 'No hosts= line in sloppy.cfg' }
$hosts = (($line -replace '^hosts=','') -split ',') | ForEach-Object { $_.Trim() }
foreach ($hostName in $hosts) {
  if ($hostName -notmatch '^[a-zA-Z0-9.-]+$') { throw "Invalid hostname: $hostName" }
}
$hostsPath = Join-Path $env:SystemRoot 'System32\drivers\etc\hosts'
$original = [System.IO.File]::ReadAllText($hostsPath)
$begin = '# BEGIN SLOPPY_CBT1_WINDOWS_LOCAL'
$end = '# END SLOPPY_CBT1_WINDOWS_LOCAL'
if (($original.Contains($begin)) -xor ($original.Contains($end))) { throw 'Incomplete Sloppy block found; inspect hosts manually.' }
$pattern = '(?ms)^' + [regex]::Escape($begin) + '\r?\n.*?^' + [regex]::Escape($end) + '\r?\n?'
$clean = [regex]::Replace($original,$pattern,'')
if ($Action -eq 'Install') {
  $lines = @($begin) + @($hosts | ForEach-Object { "127.0.0.1 $($_)" }) + @($end,'')
  $content = ($lines -join "`r`n") + $clean
} else { $content = $clean }
if ($content -ne $original) {
  $backup = "$hostsPath.sloppy-backup-$(Get-Date -Format 'yyyyMMdd-HHmmss')"
  Copy-Item -LiteralPath $hostsPath -Destination $backup -ErrorAction Stop
  $utf8 = New-Object System.Text.UTF8Encoding($false)
  [System.IO.File]::WriteAllText($hostsPath,$content,$utf8)
  & ipconfig.exe /flushdns | Out-Null
  Write-Host "[OK] $Action succeeded; backup: $backup"
} else { Write-Host "[OK] No change needed ($Action)." }
