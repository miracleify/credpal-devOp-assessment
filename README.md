CredPal DevOps Assessment

This project demonstrates a DevOps workflow for deploying a containerized Node.js application using Docker, GitHub Actions, and Terraform. The goal is to automate the process of building, deploying, and managing infrastructure while following security and deployment best practices.

1. How to Run the Application Locally
Prerequisites

Ensure the following tools are installed:

Docker

Docker Compose

Clone the Repository
git clone https://github.com/miracleify/credpal-devOp-assessment.git
cd credpal-devOp-assessment
Create Environment File
cp .env.example .env
Start the Application
docker-compose up --build

This will start:

The Node.js application container

The database container (PostgreSQL or Redis)

Access the Application Locally

Open your browser and visit:

http://localhost:3000

Health check endpoints:

http://localhost:3000/health

http://localhost:3000/status

Process endpoint (test via terminal):

curl -X POST http://localhost:3000/process \
-H "Content-Type: application/json" \
-d '{
  "data": "sample request"
}'

Or via Postman:

Open Postman

Create a New Request

Set method to POST

URL: http://localhost:3000/process

Go to Body → raw → JSON

{
 "data": "sample request"
}

Click Send

2. How to Access the Application

After deployment, the application can be accessed through the infrastructure endpoint created during deployment.

Example:

http://<application-endpoint>  # Replace with your ALB DNS from Terraform outputs

3. How to Deploy the Application

Deployment is automated using GitHub Actions CI/CD.

Deployment Process:

Code is pushed to the main branch

GitHub Actions triggers the pipeline

The pipeline performs the following steps:

Install dependencies

Build the Docker image

Push the image to the container registry

Provision infrastructure using Terraform

Deploy the application to the provisioned compute environment

This automated workflow ensures consistent and repeatable deployments.

4. Key Decisions
CI/CD

GitHub Actions automates the build and deployment pipeline

Every change pushed to main is automatically built and prepared for deployment

Infrastructure

** Terraform was chosen for Infrastructure as Code

Infrastructure is modular for maintainability, flexibility, and easier troubleshooting

user-data in compute/ec2.tf ensures EC2 instances are deployment-ready immediately by:

Installing Docker

Installing AWS CLI

Preparing the server environment

Security

Secrets and credentials are stored in GitHub Secrets, not in the repository

The application container runs as a non-root user

5. Deployment Strategy

Rolling Deployment with Automatic Rollback

Approach:

Deploy the new container version alongside the existing container

Run health checks to ensure stability

If healthy, route traffic to the new container

Stop the old container after successful switch

Automatic Rollback:

If the new container fails health checks:

Keep the previous container running

Cancel deployment of the new container

Log the failure for investigation

Benefits:

Zero downtime: Users are never impacted

Safe deployment: Only healthy containers serve traffic

Quick recovery: Rollback ensures immediate return to stable version

6. Security & Observability

Sensitive information is not stored in GitHub

HTTPS is configured for secure communication

Application runs as a non-root user inside the container

Basic logging and health checks are configured for monitoring
