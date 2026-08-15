#!/usr/bin/env bash
set -euo pipefail

python -m pip install --upgrade pip
pip install -r requirements.txt
python -m playwright install --with-deps || true
# optional rfbrowser init
rfbrowser init || true

mkdir -p allure-results
python -m robot --outputdir allure-results --listener allure_robotframework tests

if command -v allure >/dev/null 2>&1; then
  allure generate allure-results -o allure-report --clean || true
  echo "Allure report available at ./allure-report"
else
  echo "Allure CLI not found. Allure results are in ./allure-results"
fi
