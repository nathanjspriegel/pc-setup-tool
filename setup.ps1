$apps = @("Test app", "Discord.Discord", "7zip.7zip", "VideoLAN.VLC")



foreach ($app in $apps) {
    Write-Host "Checking $app..."
    winget list --id $app --exact | Out-Null

    if ($LASTEXITCODE -eq 0) {
        Write-Host "$app already installed"
    }
    elseif ($LASTEXITCODE -eq -1978335212) {
        Write-Host "Installing $app..."
        winget install --id $app --exact --silent --accept-package-agreements --accept-source-agreements

        if ($LASTEXITCODE -eq 0) {
            Write-Host "$app installed"
        }
        elseif ($LASTEXITCODE -eq -1978334964) {
            Write-Host "$app was cancelled"
        }
        else {
            Write-Host "$app failed (code $LASTEXITCODE)"
        }
    }
    else {
        Write-Host "Could not check $app (code $LASTEXITCODE)"
    }
}

