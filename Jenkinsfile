pipeline {
    agent any

    environment {
        DOCKER_HUB_USER = 'prajin06'
        IMAGE_NAME       = 'devops-app'
        IMAGE_TAG        = "${DOCKER_HUB_USER}/${IMAGE_NAME}:${BUILD_NUMBER}"
        IMAGE_LATEST     = "${DOCKER_HUB_USER}/${IMAGE_NAME}:latest"
    }

    stages {

        stage('Checkout Code') {
            steps {
                echo 'Checking out source code...'
                checkout scm
            }
        }

        stage('Build Docker Image') {
            steps {
                echo "Building Docker image: ${IMAGE_TAG}"
                sh "docker build -t ${IMAGE_TAG} -t ${IMAGE_LATEST} ."
            }
        }

        // stage('Docker Login') removed

        // stage('Push to Docker Hub') removed

        stage('Deploy to Kubernetes') {
            steps {
                echo 'Deploying to Kubernetes cluster...'
                sh 'bash deploy.sh'
            }
        }
    }

    post {
        success {
            echo "Pipeline completed successfully. Image: ${IMAGE_LATEST}"
        }
        failure {
            echo 'Pipeline failed. Check the logs above for details.'
        }
    }
}
