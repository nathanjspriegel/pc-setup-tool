$apps = @("Discord.Discord", "7zip.7zip", "VideoLAN.VLC")

$logFile = "$PSScriptRoot\setup.log" 

function Write-Log($message) {
    $time = Get-Date -Format "yyyy-MM-dd HH:mm"
    Write-Host $message
    Add-Content -Path $logFile -Value "$time | $message"
}


foreach ($app in $apps) {
    Write-Log("Checking $app...")
    winget list --id $app --exact | Out-Null

    if ($LASTEXITCODE -eq 0) {
        Write-Log("$app already installed")
    }
    elseif ($LASTEXITCODE -eq -1978335212) {
        Write-Log("Installing $app...")
        winget install --id $app --exact --silent --accept-package-agreements --accept-source-agreements

        if ($LASTEXITCODE -eq 0) {
            Write-Log("$app installed")
        }
        elseif ($LASTEXITCODE -eq -1978334964) {
            Write-Log("$app was cancelled")
        }
        else {
            Write-Log("$app failed (code $LASTEXITCODE)")
        }
    }
    else {
        Write-Log("Could not check $app (code $LASTEXITCODE)")
    }
}

