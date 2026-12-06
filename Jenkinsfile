pipeline {
    agent {
        label 'worker1'
    }

    environment {
        JAVA_HOME = '/usr/lib/jvm/java-21-openjdk-amd64'
        PATH = "${JAVA_HOME}/bin:${env.PATH}"
    }

    stages {
        stage('git clone') {
            steps {
                git branch: 'main',
                    credentialsId: 'git-cred',
                    url: 'https://github.com/rajkumardas8769-creator/jenkins-neon-game.git'
            }
        }
        stage('compile') {
            steps {
                sh 'mvn clean compile'
            }
        }
        stage('test') {
            steps {
                sh 'mvn test'
            }
        }
        stage('package') {
            steps {
                sh 'mvn package'
            }
        }
        stage('docker image creation') {
            steps {
                sh 'docker build -t neon-game-image:v1 .'
            }
        }
        stage('docker container creation') {
            steps {
                sh 'docker rm -f neon-game || true'
                sh 'docker run -d --name neon-game -p 8085:8080 neon-game-image:v1'
            }
        }
    }
}
