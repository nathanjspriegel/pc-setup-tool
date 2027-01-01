# PC Setup Tool

A PowerShell script that sets up a Windows PC by installing a list of apps with one command. It skips apps that are already installed and logs the result for each one.

## Features

- Installs apps with `winget`, without clicking through each installer
- Reads the apps from a text file, so you can change them without editing the code
- Skips apps that are already installed
- Reports apps that were cancelled, failed, or could not be checked
- Saves timestamped results to `setup.log`

## Requirements

- Windows 10 or 11
- `winget` (`winget --version` to check)

## How to use it

1. Download the project:

   ```powershell
   git clone https://github.com/nathanjspriegel/pc-setup-tool.git
   cd pc-setup-tool
   ```

2. Add the apps you want to `apps.txt`, one ID per line:

   ```
   Discord.Discord
   7zip.7zip
   VideoLAN.VLC
   ```

   To find an app's ID, run `winget search <name>`.

3. Run the script:

   ```powershell
   .\setup.ps1
   ```

   To use a different list in the same folder:

   ```powershell
   .\setup.ps1 -List lab.txt
   ```

Some apps ask for administrator permission while installing.

If Windows blocks the script, this allows scripts in the current window only:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
```

## Example log

```
2027-01-01 16:50 | Checking 7zip.7zip...
2027-01-01 16:50 | 7zip.7zip already installed
2027-01-01 16:50 | Checking VideoLAN.VLC...
2027-01-01 16:50 | Installing VideoLAN.VLC...
2027-01-01 16:51 | VideoLAN.VLC installed
```

## What I learned

- `winget` can return the same exit code for different reasons. "No package found" means *not installed* when checking the PC, but *wrong ID* when installing.
- A trailing space in the app list made an installed app look missing, so input needs to be cleaned before it is used.

## Next steps

- Add a PC health report: Windows version, free disk space, firewall, and antivirus status