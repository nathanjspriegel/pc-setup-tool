param([string]$List = "apps.txt")

$listPath = "$PSScriptRoot\$List"
$logFile = "$PSScriptRoot\setup.log"

function Write-Log($message) {
    $time = Get-Date -Format "yyyy-MM-dd HH:mm"
    Write-Host $message
    Add-Content -Path $logFile -Value "$time | $message"
}

if (-not (Test-Path -Path $listPath)) {
    Write-Log "App list not found: $listPath"
    exit 1
}

$apps = Get-Content $listPath | ForEach-Object { $_.Trim() } | Where-Object { $_ -ne "" }

foreach ($app in $apps) {
    Write-Log "Checking $app..."
    winget list --id $app --exact | Out-Null

    if ($LASTEXITCODE -eq 0) {
        Write-Log "$app already installed"
    }
    elseif ($LASTEXITCODE -eq -1978335212) {
        Write-Log "Installing $app..."
        winget install --id $app --exact --silent --accept-package-agreements --accept-source-agreements

        if ($LASTEXITCODE -eq 0) {
            Write-Log "$app installed"
        }
        elseif ($LASTEXITCODE -eq -1978334964) {
            Write-Log "$app was cancelled"
        }
        else {
            Write-Log "$app failed (code $LASTEXITCODE)"
        }
    }
    else {
        Write-Log "Could not check $app (code $LASTEXITCODE)"
    }
}

