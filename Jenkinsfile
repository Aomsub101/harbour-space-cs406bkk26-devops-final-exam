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
                            SSH_OPTS="-o StrictHostKeyChecking=no -o IdentitiesOnly=yes -i $SSH_KEY"
                            ssh $SSH_OPTS "$SSH_USER"@target "sudo systemctl stop myapp || true"
                            scp -r $SSH_OPTS ./index.js ./myapp.service "$SSH_USER"@target:/home/$SSH_USER/

                            ssh $SSH_OPTS "$SSH_USER"@target "
                                sudo mv /home/$SSH_USER/myapp.service /etc/systemd/system/myapp.service &&
                                sudo systemctl daemon-reload &&
                                sudo systemctl enable --now myapp &&
                                sudo systemctl restart myapp
                            "
                        '''
                    }
                }
            }
        }
    }
}