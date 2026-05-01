pipeline {
    agent any

    stages {
        stage('Build Docker Image') {
            steps {
                sh 'docker build -t tortoisebot_waypoints .'
            }
        }

        stage('Run Tests') {
            steps {
                sh '''
                    docker run --rm \
                        --env DISPLAY=:0 \
                        tortoisebot_waypoints \
                        /bin/bash -c "rostest tortoisebot_waypoints tortoisebot_waypoints_test.launch"
                '''
            }
        }
    }

    post {
        always {
            sh 'docker rmi tortoisebot_waypoints || true'
        }
        success {
            echo 'Build e testes concluídos com sucesso!'
        }
        failure {
            echo 'Falha no build ou nos testes.'
        }
    }
}