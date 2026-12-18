pipeline {
    agent any

    environment {
        DOCKER_REPO = "ttl.sh/aomsubdk-cs406-app-${env.BUILD_NUMBER}"
        IMAGE_TAG   = "2h"
    }

    stages {
        stage('Test') {
            steps {
                dir('app') {
                    sh '''
                        npm install express
                        node --test
                    '''
                }
            }
        }

        stage('Deploy on target VM') {
            steps {
                dir('app') {
                    withCredentials([sshUserPrivateKey(
                        credentialsId: 'target-ssh',
                        keyFileVariable: 'SSH_KEY',
                        usernameVariable: 'SSH_USER'
                    )]) {
                        sh '''
                            scp -r -o StrictHostKeyChecking=no -o IdentitiesOnly=yes -i "$SSH_KEY" ./index.js ./node_modules "$SSH_USER"@target:~
                        '''
                    }
                }
            }
        }
    }
}