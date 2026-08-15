# Robot Framework Playwright - CI-ready

This repository contains Robot Framework tests using the Browser (Playwright) library.

Structure added/recommended:

- tests/                - Robot test cases (already present)
- resources/            - shared Robot resources (keywords, variables)
- keywords/             - custom Python/Robot keyword implementations
- scripts/              - helper scripts to run tests locally (run_tests.sh / run_tests.ps1)
- Jenkinsfile           - Jenkins pipeline to run tests and archive/publish Allure results
- requirements.txt      - Python dependencies (already present)

How to run locally (Linux/macOS):

1. python -m venv .venv
2. source .venv/bin/activate
3. pip install -r requirements.txt
4. python -m playwright install --with-deps
5. ./scripts/run_tests.sh

On Windows (PowerShell):

1. python -m venv .venv
2. .\.venv\Scripts\Activate.ps1
3. pip install -r requirements.txt
4. python -m playwright install --with-deps
5. .\scripts\run_tests.ps1

Notes about CI:

- Jenkins pipeline (Jenkinsfile) installs dependencies, runs the Robot tests with the allure_robotframework listener, and archives allure-results.
- If Allure CLI is available on the agent, the pipeline will also generate an HTML report in `allure-report/`.
- Alternatively, use the Jenkins Allure plugin to publish `allure-results/` produced by the run.

