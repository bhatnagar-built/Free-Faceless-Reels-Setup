$ErrorActionPreference = "Stop"

$DestRoot = Join-Path $HOME ".gemini\config\skills"
New-Item -ItemType Directory -Force -Path $DestRoot | Out-Null

$Target = Join-Path $DestRoot "reel-studio"
if (Test-Path $Target) {
    Remove-Item -Recurse -Force $Target
}
Copy-Item -Recurse ".agents\skills\reel-studio" $Target

Write-Host "Installed reel-studio to $Target"
python "$Target\scripts\bootstrap_env.py" --check --ensure-tts
