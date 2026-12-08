pipeline {
    agent any

    parameters {
        choice(name: 'TF_ENV', choices: ['dev', 'stage', 'prod'], description: 'Which environment?')
    }

    options { disableConcurrentBuilds() }

    environment {
        AWS_CREDS = credentials('aws')
        AWS_ACCESS_KEY_ID = "${AWS_CREDS_USR}"
        AWS_SECRET_ACCESS_KEY = "${AWS_CREDS_PSW}"
    }

    stages {
        stage('Plan') {
            steps {
                sh '''
                terraform init -input=false
                terraform workspace select -or-create "$TF_ENV"
                terraform plan -var-file="$TF_ENV.tfvars" -input=false -out=tfplan
                '''
            }
        }
        stage('Review') {
            steps {
                input message: "Review the ${params.TF_ENV} plan in Console Output. Apply it?", ok: 'Approve'
            }
        }
        stage('Apply') {
            steps {
                sh 'terraform apply -input=false tfplan'
            }
        }
    }
}