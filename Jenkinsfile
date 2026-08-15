pipeline {
  agent any
  stages {
    stage('Checkout') {
      steps { checkout scm }
    }
    stage('Setup Python') {
      steps {
        // Upgrade pip and install dependencies
        sh 'python -m pip install --upgrade pip'
        sh 'pip install -r requirements.txt'
        // Install Playwright browsers
        sh 'python -m playwright install --with-deps'
        // rfbrowser init (if using Robot Framework Browser) - tolerate failure if rfbrowser not present
        sh 'rfbrowser init || true'
      }
    }
    stage('Run Tests') {
      steps {
        // Run Robot Framework tests, produce allure-results using allure-robotframework listener
        sh 'mkdir -p allure-results'
        sh 'python -m robot --outputdir output --listener "allure_robotframework:allure-results" tests'
      }
    }
    stage('Publish Allure') {
      steps {
        // Install Allure CLI if missing and generate report; otherwise leave allure-results for Jenkins plugin
        sh '''
set -euo pipefail
if ! command -v allure >/dev/null 2>&1; then
  echo "Allure CLI not found - installing"
  ALLURE_VER=2.21.0
  wget -qO /tmp/allure.zip https://github.com/allure-framework/allure2/releases/download/${ALLURE_VER}/allure-${ALLURE_VER}.zip
  unzip -q /tmp/allure.zip -d /opt/allure || true
  export PATH=/opt/allure/bin:$PATH
fi
if command -v allure >/dev/null 2>&1; then
  allure generate allure-results -o allure-report --clean || true
  echo "Allure report generated at ./allure-report"
else
  echo "Allure CLI not available - keep allure-results for Jenkins Allure plugin to publish"
fi
'''
      }
    }
  }
  post {
    always {
      archiveArtifacts artifacts: 'allure-results/**,allure-report/**,report.html,log.html,output.xml', fingerprint: true
      junit 'allure-results/**/*.xml' // optional if any junit-style results
    }
  }
}
