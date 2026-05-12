# 🚀 ECS Fargate Deployment of Dockerized Landing Page (Terraform)

## 📌 Overview
Deployed a Dockerized frontend landing page on AWS ECS Fargate using Terraform with a reusable VPC module and variable-driven infrastructure.

## 🧱 Tech Stack
AWS ECS (Fargate) | Terraform | Docker | Nginx | Vite/React

## 📁 Project Structure
```
.
├── main.tf
├── variables.tf
├── terraform.tfvars
├── outputs.tf
└── modules/vpc/
```

## 🐳 Docker
- Multi-stage build (Node.js → Nginx)
- Optimized production image
- Hosted on Docker Hub

## 🚀 Deployment
```bash
terraform init  
terraform plan -var-file=terraform.tfvars  
terraform apply -var-file=terraform.tfvars  
```

## 🌐 Access
```
http://<public-ip>
```

---

## Screenshots

### ECS Cluster
![ECS Cluster](screenshots/cluster.png)

### ECS Service
![ECS Service](screenshots/service.png)

### Application UI
![Frontend UI](screenshots/ui.png)

---

## 🎯 Highlights
- Deployed containerized UI app on ECS Fargate  
- Built reusable Terraform VPC module  
- Implemented variable-driven infrastructure  
- Integrated Docker with AWS ECS  

## 👨‍💻 Author
Muhammad Adeel  
DevOps Enthusiast | AWS | Terraform | Docker | CI/CD
