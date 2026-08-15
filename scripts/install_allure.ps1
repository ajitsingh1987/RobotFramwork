param(
  [string]$Version = '2.21.0'
)

Write-Host "Installing Allure CLI version $Version"

# Try choco first
if (Get-Command choco -ErrorAction SilentlyContinue) {
  try {
    choco install allure.commandline -y --version $Version
    Write-Host 'Installed Allure via choco'
    return
  } catch {
    Write-Host "choco install failed: $_"
  }
}

# Fallback: download zip and extract
$zip = Join-Path $env:TEMP "allure-$Version.zip"
$dest = Join-Path $env:ProgramFiles "allure"

try {
  Invoke-WebRequest -Uri "https://github.com/allure-framework/allure2/releases/download/$Version/allure-$Version.zip" -OutFile $zip -UseBasicParsing
  if (-Not (Test-Path $dest)) { New-Item -ItemType Directory -Path $dest | Out-Null }
  Expand-Archive -Path $zip -DestinationPath $dest -Force
  Write-Host "Extracted Allure to $dest"
  $bin = Join-Path $dest 'bin'
  Write-Host "Add $bin to PATH for current session"
  $env:Path = $env:Path + ";" + $bin
} catch {
  Write-Host "Failed to install Allure: $_"
  exit 1
}
