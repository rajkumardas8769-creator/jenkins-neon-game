pipeline {
    agent any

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