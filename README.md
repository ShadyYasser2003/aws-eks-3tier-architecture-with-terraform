# ☁️ 3-Tier Web Application on AWS EKS with DynamoDB

![Terraform](https://img.shields.io/badge/Terraform-Infrastructure-purple?logo=terraform)
![Kubernetes](https://img.shields.io/badge/Kubernetes-Orchestration-blue?logo=kubernetes)
![AWS](https://img.shields.io/badge/AWS-EKS%20%7C%20DynamoDB-orange?logo=amazon-aws)
![Python](https://img.shields.io/badge/Python-Flask-yellow?logo=python)
![Docker](https://img.shields.io/badge/Docker-Containerization-blue?logo=docker)

A fully automated, scalable **3-Tier Web Application** deployed on **AWS EKS** using **Terraform** for Infrastructure as Code (IaC). The application features a Python-based frontend, a backend API, and **AWS DynamoDB** for persistence, orchestrated via Kubernetes with an **AWS Load Balancer Controller**.

---

## 🏗 Architecture Overview

This project implements a cloud-native microservices architecture:

```mermaid
graph LR
  User((Client)) -- HTTPS --> ALB[AWS ALB Ingress]
  subgraph "AWS EKS Cluster"
    ALB -- Route / --> Front[Frontend Pods]
    ALB -- Route /api --> Back[Backend Pods]
  end
  subgraph "AWS Cloud Services"
    Back -- Boto3 SDK --> DynamoDB[(Amazon DynamoDB)]
    Terraform[Terraform] -- Provisions --> EKS[EKS Cluster] & DynamoDB
  end
```

### Key Features

- **Infrastructure as Code**: Complete AWS infrastructure (VPC, EKS, IAM Roles, DynamoDB) provisioned using Terraform Modules.
- **Kubernetes Orchestration**: Deployments, Services, and Ingress resources managed via Kubernetes manifests.
- **Traffic Management**: Utilizes AWS Load Balancer Controller to provision an Application Load Balancer (ALB) automatically.
- **Database**: Serverless NoSQL persistence using Amazon DynamoDB.
- **Containerization**: Optimized Dockerfiles for Python Flask applications.

---

## 📂 Project Structure

```plaintext
.
├── backend/                # Python API connecting to DynamoDB
│   ├── app.py
│   └── Dockerfile
├── frontend/               # User Interface (Flask App)
│   ├── templates/
│   └── Dockerfile
├── k8s/                    # Kubernetes Manifests
│   ├── ALB-controller/     # Ingress Controller Setup
│   └── vote-app/           # Application Deployments & Services
├── terraform/              # Infrastructure as Code
│   ├── modules/            # Reusable Terraform Modules
│   ├── main.tf             # Main configuration
│   └── backend.tf          # State management
└── steps/                  # Deployment documentation/scripts
```

---

## 🛠 Prerequisites

Ensure the following tools are installed and configured:

- **AWS CLI** (Configured with Administrator access)
- **Terraform** (v1.5+)
- **Docker Desktop**
- **kubectl**
- **eksctl** (Optional, useful for debugging)

---

## 🚀 Deployment Guide

### Phase 1: Infrastructure Provisioning (Terraform)

1. Navigate to the Terraform directory:
   ```bash
   cd terraform
   terraform init
   terraform plan
   terraform apply --auto-approve
   ```
   > **Note**: This process may take 15-20 minutes to provision the EKS Cluster.

---

### Phase 2: Docker Build & Push

1. Build and push the container images to your registry (e.g., ECR or Docker Hub):

   **Backend:**
   ```bash
   cd ../backend
   docker build -t your-dockerhub-user/3tier-backend:latest .
   docker push your-dockerhub-user/3tier-backend:latest
   ```

   **Frontend:**
   ```bash
   cd ../frontend
   docker build -t your-dockerhub-user/3tier-frontend:latest .
   docker push your-dockerhub-user/3tier-frontend:latest
   ```

   > **Important**: Update the image names in `k8s/vote-app/` manifests to match your registry URL.

---

### Phase 3: Kubernetes Deployment

1. Configure `kubectl` to connect to your EKS cluster:
   ```bash
   aws eks update-kubeconfig --region us-east-1 --name <CLUSTER_NAME>
   ```

2. Install the ALB Controller:
   - Follow the manifests in `k8s/ALB-controller` to set up the Ingress Controller and Service Accounts.

3. Deploy the application:
   ```bash
   kubectl apply -f k8s/vote-app/
   ```

4. Verify the Ingress:
   ```bash
   kubectl get ingress
   ```
   - Copy the **ADDRESS** (ALB DNS Name) and open it in your browser.

---

## 🧹 Cleanup

To avoid incurring AWS charges, destroy the infrastructure when done:

1. Delete Kubernetes resources:
   ```bash
   kubectl delete -f k8s/vote-app/
   ```

2. Destroy the Terraform-managed infrastructure:
   ```bash
   cd terraform
   terraform destroy --auto-approve
   ```

---

Enjoy your scalable, cloud-native 3-Tier Web Application! 🎉