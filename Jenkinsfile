pipeline {
    agent any

    stages {

        stage('Checkout') {
            steps {
                echo 'Clonage du dépôt Git...'
                git branch: 'master', url: 'https://github.com/1111111122334/projetS3.git'
            }
        }

        stage('Build & Deploy') {
            steps {
                echo 'Déploiement sur Tomcat...'
                bat 'C:\\Users\\Public\\projetS3-master\\eclipse-workspace\\projetS3\\deploy.bat'
            }
        }

        stage('SonarQube Analysis') {
            steps {
                echo 'Analyse de qualité du code avec SonarQube...'
                withSonarQubeEnv('SonarQube-Local') {
                    bat """
                        sonar-scanner ^
                        -Dsonar.projectKey=projetS3 ^
                        -Dsonar.sources=src ^
                        -Dsonar.java.binaries=build
                    """
                }
            }
        }
    }

    post {
        success {
            echo '✅ Build, déploiement et analyse SonarQube réussis !'
        }
        failure {
            echo '❌ Erreur lors du pipeline.'
        }
    }
}
