$root = Split-Path -Parent $PSScriptRoot
$port = 12401
$section = ''
foreach ($line in Get-Content -LiteralPath (Join-Path $root 'sloppy.cfg')) {
    if ($line -match '^\s*\[([^]]+)\]') { $section = $Matches[1].ToLowerInvariant(); continue }
    if ($section -eq 'dispatch' -and $line -match '^\s*bind_port\s*=\s*(\d+)') {
        $candidate = [int]$Matches[1]
        if ($candidate -ge 1 -and $candidate -le 65535) { $port = $candidate }
        break
    }
}
$address = "http://127.0.0.1:$port/"
for ($i = 0; $i -lt 90; $i++) {
    try {
        $response = Invoke-WebRequest -Uri $address -UseBasicParsing -TimeoutSec 2
        if ($response.Headers['Content-Type'] -notlike 'image/png*') { throw 'Server not ready' }
        Start-Process $address
        exit 0
    } catch { Start-Sleep -Seconds 1 }
}
Write-Host "Sloppy Lite: $address is not available."
