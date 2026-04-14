# AWS EC2 NGINX Web Server using Terraform

This project demonstrates how to deploy a production-ready Linux web server on **Amazon Web Services (AWS)** using **Terraform** as Infrastructure as Code (IaC). The setup provisions an **Amazon EC2 instance** running **Amazon Linux 2023**, installs and configures **NGINX**, and exposes it securely to the public internet.

In addition to basic provisioning, the project follows AWS best practices by incorporating security, monitoring, automation, and backup strategies.

---

## 🧩 Project Overview

The goal of this project is to build a foundational yet realistic cloud infrastructure that mirrors real-world deployment patterns. You will launch an EC2 instance capable of serving static web content while maintaining security, scalability, and operational efficiency.

By the end of this project, you will have:
- A publicly accessible NGINX web server
- Secure SSH access
- Persistent public IP addressing
- Monitoring and logging
- Automated AMI backups triggered by AWS Lambda

---

## ❓ Problem This Project Solves

In many real-world scenarios, teams face challenges such as:

- Manual server provisioning leading to configuration drift  
- Inconsistent environments across deployments  
- Security risks due to misconfigured network access  
- No automated recovery or backup strategy  
- Limited visibility into server health and performance  

This project addresses those problems by:

- **Automating infrastructure provisioning** using Terraform, ensuring repeatable and consistent deployments  
- **Applying infrastructure as code (IaC)** principles to eliminate manual setup errors  
- **Securing access** with properly scoped security groups and restricted SSH access  
- **Ensuring reliability** through Elastic IPs and automated AMI backups  
- **Improving observability** with CloudWatch monitoring and logging  

Overall, this project provides a **robust baseline architecture** that can be safely extended into more complex systems such as Auto Scaling groups, Load Balancers, and CI/CD pipelines.

---

## 🛠️ Tech Stack

- **AWS EC2** – Compute service for virtual servers  
- **Amazon Linux 2023** – Lightweight, AWS-optimized Linux OS  
- **NGINX** – High-performance web server and reverse proxy  
- **Terraform** – Infrastructure as Code for provisioning AWS resources  
- **Security Groups** – Virtual firewalls for instance-level security  
- **Elastic IP (EIP)** – Static public IP for consistent access  
- **User Data** – Bootstrapping scripts for automated configuration  
- **CloudWatch** – Monitoring and logging  
- **AWS Lambda** – Triggered automation for AMI backups  
- **Amazon Machine Images (AMI)** – Instance backups and recovery  

---

## 🏗️ Architecture

- EC2 instance (`t3.micro`, free-tier eligible)
- Public subnet with internet access
- Security group allowing:
  - HTTP (port 80)
  - SSH (port 22, restricted to your IP)
- Elastic IP associated with the instance
- Lambda function triggered to create AMI backups
- CloudWatch metrics for instance monitoring

---

## 🏗️ Architecture Diagram

<p align="center">
  <img src="doc/images/aws-ec2-nginx-architecture.png" alt="AWS EC2 NGINX Architecture" width="800"/>
</p>

---

## 📌 Use Cases

- Learning Terraform with AWS
- Building a baseline EC2 production environment
- Dev/Test environments
- Proof-of-concept infrastructure

---

