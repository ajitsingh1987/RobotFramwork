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
        // Generate Allure report if CLI available, otherwise archive results for Jenkins Allure plugin
        sh '''
if command -v allure >/dev/null 2>&1; then
  allure generate allure-results -o allure-report --clean || true
  echo "Allure report generated at ./allure-report"
else
  echo "Allure CLI not found - keep allure-results for Jenkins Allure plugin to publish"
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
