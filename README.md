# Secure AWS Landing Zone with Terraform & DevSecOps

## Project Overview

The aim of this project is to demonstrate the deployment of a secure AWS Landing Zone using Infrastructure as Code (IaC) with Terraform. The objective was to build a production-inspired cloud networking environment while following security best practices including least privilege, infrastructure validation, audit logging, and automated configuration management.

The infrastructure was deployed into AWS Sydney (`ap-southeast-2`) and designed using a modular Terraform approach.

---

## Objectives

- Deploy AWS infrastructure entirely through Terraform
- Build a multi-subnet VPC architecture
- Apply the Principle of Least Privilege using IAM
- Enable CloudTrail for API auditing
- Enable VPC Flow Logs for network visibility
- Implement security groups with least-privilege access
- Validate infrastructure before deployment
- Prepare the project for DevSecOps CI/CD integration

---

## Architecture

The landing zone consists of:

- Virtual Private Cloud (VPC)
- Internet Gateway
- Public Subnet
- Two Private Subnets across separate Availability Zones
- NAT Gateway
- Public and Private Route Tables
- Security Groups
- CloudTrail
- CloudWatch Log Group
- VPC Flow Logs
- S3 Bucket for CloudTrail logs
- Least-Privilege IAM Policy

Architecture Diagram

                        Internet
                            │
                    Internet Gateway
                            │
                 Public Route Table
                            │
                 Public Subnet (AZ-a)
                            │
                      NAT Gateway
                            │
           ┌────────────────┴────────────────┐
           │ │
   Private Subnet A Private Subnet B
           │ │
           └───────────────VPC───────────────┘
                     │
              Security Groups
                     │
             VPC Flow Logs
                     │
             CloudWatch Logs

CloudTrail ───────────────► S3 Bucket

---

## Security Features

### Infrastructure as Code

All infrastructure was deployed using Terraform without manual AWS resource creation.

### Network Segmentation

- Public subnet for internet-facing resources
- Private subnets for internal workloads
- NAT Gateway for secure outbound internet access

### Least Privilege

A custom IAM policy was created instead of relying on broad AWS managed policies.

### Security Groups

Network access follows a least-privilege model by allowing only required inbound traffic while restricting unnecessary exposure.

### Monitoring & Logging

- AWS CloudTrail enabled
- VPC Flow Logs enabled
- CloudWatch Log Group configured
- S3 bucket used for CloudTrail storage

---

## Technologies Used

- Terraform
- AWS VPC
- IAM
- CloudTrail
- CloudWatch
- VPC Flow Logs
- S3
- VS Code
- Git
- GitHub

---

## Repository Structure

```text
terraform/
│
├── provider.tf
├── versions.tf
├── variables.tf
├── terraform.tfvars.example
├── network.tf
├── security.tf
├── iam.tf
├── logging.tf
└── outputs.tf
```

---

## Deployment Process

```bash
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```

---

## Lessons Learned

This project reinforced several cloud engineering and security concepts:

- Terraform state management
- AWS networking fundamentals
- Infrastructure validation before deployment
- Security-first cloud architecture
- Principle of Least Privilege
- Importance of audit logging
- Modular Terraform design

---

## Future Improvements

- Integrate Checkov into GitHub Actions
- Encrypt the S3 bucket with AWS KMS
- Store Terraform state remotely in S3 with DynamoDB locking
- Convert the project into reusable Terraform modules
- Deploy EC2 workloads into the private subnets
- Integrate CloudTrail logs with Microsoft Sentinel