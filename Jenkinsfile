pipeline {
    agent any

    stages {
        stage('Build Docker Image') {
            steps {
                sh '''
                    cd ~/simulation_ws/src/ros1_ci
                    docker-compose up -d
                    sleep 20
                '''
            }
        }

        stage('Run Tests') {
            steps {
                sh '''
                    docker run --rm \
                        --name tortoisebot_test \
                        --net=host \
                        --env DISPLAY=:0 \
                        tortoisebot_waypoints \
                        /bin/bash -c "
                            source /ros1_ws/devel/setup.bash &&
                            rostest tortoisebot_waypoints tortoisebot_waypoints_test.launch
                        "
                '''
            }
        }
    }

    post {
        always {
            sh '''
                cd /home/user/simulation_ws/src/ros1_ci
                docker-compose down
                docker rmi tortoisebot_waypoints || true
            '''
        }
        success {
            echo 'Build e testes concluídos com sucesso!'
        }
        failure {
            echo 'Falha no build ou nos testes.'
        }
    }
}