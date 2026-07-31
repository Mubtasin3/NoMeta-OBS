# Close OBS if it's running
Get-Process obs64 -ErrorAction SilentlyContinue | Stop-Process -Force

# Your GitHub Release ZIP
$DownloadURL = "https://github.com/Mubtasin3/NoMeta-OBS/releases/download/v1.0/obs-studio.zip"

# Paths
$TempZip = "$env:TEMP\obs-studio.zip"
$ExtractPath = "$env:TEMP\obs-temp"
$Dest = "$env:APPDATA\obs-studio"

# Clean up old temp files
Remove-Item $TempZip -Force -ErrorAction SilentlyContinue
Remove-Item $ExtractPath -Recurse -Force -ErrorAction SilentlyContinue

# Download
Invoke-WebRequest -Uri $DownloadURL -OutFile $TempZip

# Extract
Expand-Archive -Path $TempZip -DestinationPath $ExtractPath -Force

# Remove old OBS settings
if (Test-Path $Dest) {
    Remove-Item $Dest -Recurse -Force
}

# Copy new folder
Copy-Item "$ExtractPath\obs-studio" $Dest -Recurse -Force

# Clean up
Remove-Item $TempZip -Force
Remove-Item $ExtractPath -Recurse -Force

Write-Host "Installation completed!"
Pause