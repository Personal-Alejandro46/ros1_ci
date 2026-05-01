pipeline {
    agent any

    stages {
        stage('Build Docker Image') {
            steps {
                sh 'docker build -t ros1_ci_image .'
            }
        }

        stage('Run Tests') {
            steps {
                sh '''
                    docker run --rm \
                        --env DISPLAY=:0 \
                        ros1_ci_image \
                        /bin/bash -c "/ros1_ws/run_tests.sh"
                '''
            }
        }
    }

    post {
        always {
            sh 'docker rmi ros1_ci_image || true'
        }
        success {
            echo 'Build e testes concluídos com sucesso!'
        }
        failure {
            echo 'Falha no build ou nos testes.'
        }
    }
}