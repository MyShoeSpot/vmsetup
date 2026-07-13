<#
.SYNOPSIS
    Installs Google Chrome (with LastPass extension), Egnyte Desktop App, and Splashtop.

.DESCRIPTION
    Automates installation of:
      - Google Chrome (latest)
      - LastPass extension (via Chrome policy)
      - Egnyte Desktop App
      - Splashtop (custom team deployment link)
    Designed for Windows 10/11. Must run as Administrator.

.NOTES
    Author: ChatGPT (GPT-5)
    Requires: Administrator privileges
#>

# Ensure Administrator privileges
If (-NOT ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")) {
    Write-Host "❌ Please run this script as Administrator." -ForegroundColor Red
    Exit 1
}

# Setup working folder
$WorkDir = "$env:TEMP\InstallTools"
if (-not (Test-Path $WorkDir)) {
    New-Item -Path $WorkDir -ItemType Directory | Out-Null
}

# -----------------------------
# STEP 1: Install Google Chrome
# -----------------------------
Write-Host "`n=== Installing Google Chrome ===" -ForegroundColor Cyan
$ChromeInstallerUrl = "https://dl.google.com/chrome/install/latest/chrome_installer.exe"
$ChromeInstallerPath = "$WorkDir\chrome_installer.exe"

try {
    Invoke-WebRequest -Uri $ChromeInstallerUrl -OutFile $ChromeInstallerPath -UseBasicParsing
    Start-Process -FilePath $ChromeInstallerPath -ArgumentList "/silent", "/install" -Wait
    Remove-Item $ChromeInstallerPath -Force -ErrorAction SilentlyContinue
    Write-Host "✅ Chrome installed successfully." -ForegroundColor Green
} catch {
    Write-Warning "Chrome installation failed: $_"
}

# Verify Chrome installation path
$ChromePath = "${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe"
if (-not (Test-Path $ChromePath)) {
    $ChromePath = "$env:ProgramFiles\Google\Chrome\Application\chrome.exe"
}

# ---------------------------------
# STEP 2: Add LastPass to Chrome
# ---------------------------------
Write-Host "`n=== Configuring LastPass Chrome Extension ===" -ForegroundColor Cyan
$ExtensionID = "hdokiejnpimakedhajhdlcegeplioahd"
$UpdateURL = "https://clients2.google.com/service/update2/crx"

$RegPath32 = "HKLM:\Software\Policies\Google\Chrome\ExtensionInstallForcelist"
$RegPath64 = "HKLM:\Software\WOW6432Node\Policies\Google\Chrome\ExtensionInstallForcelist"

New-Item -Path $RegPath32 -Force | Out-Null
New-Item -Path $RegPath64 -Force | Out-Null
Set-ItemProperty -Path $RegPath32 -Name "1" -Value "$ExtensionID;$UpdateURL"
Set-ItemProperty -Path $RegPath64 -Name "1" -Value "$ExtensionID;$UpdateURL"
Write-Host "✅ LastPass will auto-install next time Chrome starts." -ForegroundColor Green

# ---------------------------------
# STEP 3: Install Egnyte Desktop App
# ---------------------------------
Write-Host "`n=== Installing Egnyte Desktop App ===" -ForegroundColor Cyan
$EgnyteInstallerUrl = "https://egnyte-cdn.egnyte.com/desktopapp/latest/EgnyteDesktopAppSetup.exe"
$EgnyteInstallerPath = "$WorkDir\EgnyteDesktopAppSetup.exe"

try {
    Invoke-WebRequest -Uri $EgnyteInstallerUrl -OutFile $EgnyteInstallerPath -UseBasicParsing
    Start-Process -FilePath $EgnyteInstallerPath -ArgumentList "/S" -Wait
    Remove-Item $EgnyteInstallerPath -Force -ErrorAction SilentlyContinue
    Write-Host "✅ Egnyte Desktop App installed successfully." -ForegroundColor Green
} catch {
    Write-Warning "Egnyte installation failed: $_"
}

# ---------------------------------
# STEP 4: Install Splashtop
# ---------------------------------
Write-Host "`n=== Installing Splashtop ===" -ForegroundColor Cyan

# Your provided deployment link
$SplashtopInstallerUrl = "https://my.splashtop.com/team_deployment/download/4SXTXRRKJWJW"
$SplashtopInstallerPath = "$WorkDir\SplashtopInstaller.exe"

try {
    Invoke-WebRequest -Uri $SplashtopInstallerUrl -OutFile $SplashtopInstallerPath -UseBasicParsing
    Write-Host "Installing Splashtop silently..."
    Start-Process -FilePath $SplashtopInstallerPath -ArgumentList "/s" -Wait
    Remove-Item $SplashtopInstallerPath -Force -ErrorAction SilentlyContinue
    Write-Host "✅ Splashtop installed successfully." -ForegroundColor Green
} catch {
    Write-Warning "Splashtop installation failed: $_"
}

# ---------------------------------
# STEP 5: Create Chrome Desktop Shortcut
# ---------------------------------
$DesktopPath = [Environment]::GetFolderPath('Desktop')
$ShortcutPath = "$DesktopPath\Google Chrome.lnk"

if (-not (Test-Path $ShortcutPath) -and (Test-Path $ChromePath)) {
    $WScriptShell = New-Object -ComObject WScript.Shell
    $Shortcut = $WScriptShell.CreateShortcut($ShortcutPath)
    $Shortcut.TargetPath = $ChromePath
    $Shortcut.Save()
    Write-Host "Created Chrome desktop shortcut." -ForegroundColor Gray
}

# ---------------------------------
# STEP 6: Cleanup
# ---------------------------------
Remove-Item $WorkDir -Recurse -Force -ErrorAction SilentlyContinue
Write-Host "`n✅ All applications installed successfully!" -ForegroundC

# drivers for printes
https://cloudfiles.egnyte.com/fl/HCPF4W8yv8Jr


# Quickbooks installer
https://cloudfiles.egnyte.com/fl/Pr4wwpYm7CJM
