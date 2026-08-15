Set-StrictMode -Version Latest

python -m pip install --upgrade pip
pip install -r requirements.txt
python -m playwright install --with-deps

# rfbrowser init may not exist; ignore errors
try { rfbrowser init } catch { Write-Host 'rfbrowser init not available or failed; continuing' }

New-Item -ItemType Directory -Force -Path .\allure-results | Out-Null
python -m robot --outputdir output --listener "allure_robotframework:allure-results" tests

if (Get-Command allure -ErrorAction SilentlyContinue) {
    allure generate allure-results -o allure-report --clean
    Write-Host 'Allure report available at .\allure-report'
} else {
    Write-Host 'Allure CLI not found. Allure results are in .\allure-results'
}
