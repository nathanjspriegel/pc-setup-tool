$apps = @("Discord.Discord", "7zip.7zip", "VideoLAN.VLC")

foreach ($app in $apps) {
    Write-Host "Installing $app..."
    winget install --id $app --exact --silent --accept-package-agreements --accept-source-agreements

    if ($LASTEXITCODE -eq 0) {
        Write-Host "$app installed"
    }
    elseif ($LASTEXITCODE -eq -1978335189) {
        Write-Host "$app already installed and up to date"
    }
    elseif ($LASTEXITCODE -eq -1978334964) {
        Write-Host "$app was cancelled"
    }
    else {
        Write-Host "$app failed (code $LASTEXITCODE)"
    }
}
