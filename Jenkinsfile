pipeline {
    agent any

    environment {
        DOCKER_REPO = "ttl.sh/aomsubdk-cs406-app-${env.BUILD_NUMBER}"
        IMAGE_TAG   = "2h"
    }

    stages {
        stage('Build Image') {
            steps {
                sh 'docker build -t "${DOCKER_REPO}:${IMAGE_TAG}" .'
            }
        }

        stage('Push Image') {
            steps {
                sh 'docker push "${DOCKER_REPO}:${IMAGE_TAG}"'
            }
        }
    }
}