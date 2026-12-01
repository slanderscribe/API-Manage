# Summarizes gateway request logs by consumer: request count, errors, and average latency.
# Run from the api-gateway-local folder after make-traffic.ps1.

$logPath = Join-Path $PSScriptRoot "logs\requests.log"

if (-not (Test-Path $logPath)) {
    Write-Host "No log file found at $logPath. Check that the logs folder is mounted and the gateway restarted."
    exit 1
}

$entries = Get-Content $logPath | Where-Object { $_.Trim() -ne "" } | ForEach-Object { $_ | ConvertFrom-Json }

$rows = $entries | ForEach-Object {
    $consumer = if ($_.consumer -and $_.consumer.username) { $_.consumer.username } else { "(no valid key)" }
    [PSCustomObject]@{
        Consumer  = $consumer
        Status    = [int]$_.response.status
        LatencyMs = [double]$_.latencies.request
    }
}

$summary = $rows | Group-Object Consumer | ForEach-Object {
    $group = $_.Group
    [PSCustomObject]@{
        Consumer      = $_.Name
        Requests      = $group.Count
        Success_2xx   = ($group | Where-Object { $_.Status -ge 200 -and $_.Status -lt 300 }).Count
        Errors_4xx    = ($group | Where-Object { $_.Status -ge 400 -and $_.Status -lt 500 }).Count
        AvgLatencyMs  = [math]::Round((($group | Measure-Object LatencyMs -Average).Average), 1)
    }
}

$summary | Format-Table -AutoSize

Write-Host "Status breakdown:"
$rows | Group-Object Status | Sort-Object Name | Format-Table @{n="Status";e={$_.Name}}, Count -AutoSize
