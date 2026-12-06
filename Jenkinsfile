pipeline {
    agent { label 'rust' }

    options {
        disableConcurrentBuilds()
        timestamps()
    }

    environment {
        CARGO_TERM_COLOR = 'always'
    }

    stages {
        stage('Toolchain') {
            steps {
                sh 'rustc --version'
                sh 'cargo --version'
            }
        }

        stage('Format') {
            steps {
                sh 'cargo fmt --check'
            }
        }

        stage('Check') {
            steps {
                sh 'cargo check --all-targets --all-features'
            }
        }

        stage('Test') {
            steps {
                sh 'cargo test --all-features --all-targets'
            }
        }

        stage('Clippy') {
            steps {
                sh 'cargo clippy --all-targets --all-features -- -D warnings'
            }
        }
    }

    post {
        always {
            archiveArtifacts artifacts: 'Cargo.lock', allowEmptyArchive: true
        }
    }
}

