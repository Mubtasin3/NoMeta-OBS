# Run as Administrator if needed

# -------- SETTINGS --------
$OBSInstaller = "https://github.com/obsproject/obs-studio/releases/download/31.1.2/OBS-Studio-31.1.2-Windows-x64-Installer.exe"
$ConfigZip = "https://github.com/Mubtasin3/NoMeta-OBS/releases/download/v1.0/obs-studio.zip"

$Installer = "$env:TEMP\OBSSetup.exe"
$Zip = "$env:TEMP\obs.zip"
$Extract = "$env:TEMP\OBS_Config"
$OBSConfig = "$env:APPDATA\obs-studio"

# -------- CLEANUP --------
Remove-Item $Installer -Force -ErrorAction SilentlyContinue
Remove-Item $Zip -Force -ErrorAction SilentlyContinue
Remove-Item $Extract -Recurse -Force -ErrorAction SilentlyContinue

# -------- DOWNLOAD OBS --------
Write-Host "Downloading OBS..."
Invoke-WebRequest $OBSInstaller -OutFile $Installer

# -------- INSTALL OBS --------
Write-Host "Installing OBS..."
Start-Process $Installer -ArgumentList "/S" -Wait

# -------- CLOSE OBS --------
Get-Process obs64 -ErrorAction SilentlyContinue | Stop-Process -Force

# -------- DOWNLOAD CONFIG --------
Write-Host "Downloading configuration..."
Invoke-WebRequest $ConfigZip -OutFile $Zip

# -------- EXTRACT --------
Expand-Archive $Zip -DestinationPath $Extract -Force

# -------- REPLACE CONFIG --------
if(Test-Path $OBSConfig){
    Remove-Item $OBSConfig -Recurse -Force
}

Copy-Item "$Extract\obs-studio" $OBSConfig -Recurse -Force

# -------- CLEANUP --------
Remove-Item $Installer -Force
Remove-Item $Zip -Force
Remove-Item $Extract -Recurse -Force

# -------- START OBS --------
$OBSExe = "${env:ProgramFiles}\obs-studio\bin\64bit\obs64.exe"

if(Test-Path $OBSExe){
    Start-Process $OBSExe
}

Write-Host ""
Write-Host "OBS installed and configured successfully!"
Pause