pipeline {
    agent any {
        label 'worker1'
    }
     environment {
        JAVA_HOME = '/usr/lib/jvm/java-21-amazon-corretto.x86_64'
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
                sh 'mvn  test'
            }
        }
         stage('packaage') {
            steps {
                sh 'mvn package'
            }
        }
    }
}
