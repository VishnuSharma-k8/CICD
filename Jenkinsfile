pipealine {
    agent any
    environment {
        DOCKERHUB = credentials('dockerhub')
    }
    stages {
        stage('Build') {
            steps {
                sh 'docker build -t $DOCKERHUB_USR/py-demo:$BUILD_NUMBER .'
            }
        }
        stage('Test') {
            steps {
                sh 'docker run --rm $DOCKERHUB_USR/py-demo:$BUILD_NUMBER python -m unittest -v'
            }
        }
        stage('Push') {
            steps {
                sh 'echo "$DOCKERHUB_PSW" | docker login -u "$DOCKERHUB_USR" --password-stdin'
                sh 'docker push $DOCKERHUB_USR/py-demo:$BUILD_NUMBER'
            }
        }
        stage('Deploy') {
            steps {
                input 'Deploy?'
                sh 'docker rm -f py-demo || true'
                sh 'docker run -d --name py-demo -p 8081:8000 $DOCKERHUB_USR/py-demo:$BUILD_NUMBER'
            }
        }
    }
    post {
        always { sh 'docker logout' }
    }
}
