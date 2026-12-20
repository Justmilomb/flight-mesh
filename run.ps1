$port = 8080
$job = Start-Job -ScriptBlock { param($d, $p) Set-Location $d; python -m http.server $p --bind 127.0.0.1 } -ArgumentList $PWD.Path, $port
Start-Sleep -Milliseconds 900
Start-Process "http://localhost:$port"
Write-Host "Flight Mesh running at http://localhost:$port - press Ctrl+C to stop"
try { Wait-Job $job | Out-Null } finally { Stop-Job $job -ErrorAction SilentlyContinue; Remove-Job $job -Force -ErrorAction SilentlyContinue }
