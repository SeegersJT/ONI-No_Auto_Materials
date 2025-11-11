# build.ps1
param(
    [string]$Configuration = "Release"
)

$root = Split-Path -Parent $MyInvocation.MyCommand.Definition
$src  = Join-Path $root "src"
$out  = Join-Path $src "bin\$Configuration"
$mod  = Join-Path $root "mod"

Write-Host "Building mod..."
dotnet build $src --configuration $Configuration

Write-Host "Copying DLL to mod folder..."
Copy-Item "$out\NoAutoMaterials.dll" $mod -Force

Write-Host "Uploading to Steam Workshop..."
$steamcmd = "C:\steamcmd\steamcmd.exe"
$workshopVdf = Join-Path $root "steam_upload.vdf"

& $steamcmd +login $env:STEAM_USER $env:STEAM_PASS +workshop_build_item "$workshopVdf" +quit

Write-Host "Upload complete!"