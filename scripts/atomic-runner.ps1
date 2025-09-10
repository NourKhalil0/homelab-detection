# Atomic Red Team - Automated Test Runner
# Runs a defined set of ATT&CK techniques and logs results

$techniques = @(
    @{ ID = "T1059.001"; Test = 1; Name = "PowerShell Encoded Command" },
    @{ ID = "T1059.003"; Test = 1; Name = "Windows Command Shell" },
    @{ ID = "T1003.001"; Test = 1; Name = "LSASS Memory Dump" },
    @{ ID = "T1053.005"; Test = 1; Name = "Scheduled Task" },
    @{ ID = "T1110.001"; Test = 1; Name = "Password Spraying" }
)

$logFile = ".\atomic-results-$(Get-Date -Format 'yyyyMMdd-HHmm').log"

foreach ($technique in $techniques) {
    Write-Host "[*] Running $($technique.ID) - $($technique.Name)" -ForegroundColor Cyan
    Add-Content -Path $logFile -Value "$(Get-Date) | $($technique.ID) | $($technique.Name) | STARTED"
    
    try {
        Invoke-AtomicTest $technique.ID -TestNumbers $technique.Test -ErrorAction Stop
        Add-Content -Path $logFile -Value "$(Get-Date) | $($technique.ID) | COMPLETED"
        Write-Host "[+] Done" -ForegroundColor Green
    } catch {
        Add-Content -Path $logFile -Value "$(Get-Date) | $($technique.ID) | ERROR: $_"
        Write-Host "[-] Error: $_" -ForegroundColor Red
    }
    
    Start-Sleep -Seconds 5
}

Write-Host "`n[*] Results saved to $logFile" -ForegroundColor Yellow
