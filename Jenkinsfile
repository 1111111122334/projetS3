pipeline {
    agent any

    stages {
        stage('Checkout') {
            steps {
                // Cloner le repo
                git branch: 'master', url: 'https://github.com/1111111122334/projetS3.git'
            }
        }

        stage('Build & Deploy') {
            steps {
                // Exécuter ton script batch pour déployer sur Tomcat
                bat 'C:\\Users\\Public\\projetS3-master\\eclipse-workspace\\projetS3\\deploy.bat'
            }
        }
    }

    post {
        success { echo 'Build et déploiement réussis !' }
        failure { echo 'Erreur dans le build.' }
    }
}
