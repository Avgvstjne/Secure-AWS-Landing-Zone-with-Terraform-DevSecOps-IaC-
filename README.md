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

## Troubleshooting, Engineering decisions & Lessons Learned

With this project several iterations was required before reaching a successful deployment. Instead of simply applying fixes, each issue was investigated to understand the underlying Terraform or AWS behaviour.

* Resource Dependency Timing

During deployment, Terraform occasionally attempted to create resources before dependent AWS services had fully propagated.    
Although Terraform automatically builds a dependency graph, AWS resources can experience short propagation delays after creation.    
To make deployments deterministic, explicit dependencies were introduced using:     
```
depends_on = [
  aws_iam_role.example,
  aws_cloudtrail.main
]
```
This ensures Terraform waits until critical resources are fully created before provisioning dependent infrastructure.

Lesson Learned:    
Terraform understands resource relationships.    
Cloud providers do not always become immediately available.   
Explicit dependencies improve deployment reliability.

---

* IAM Permission Validation

Some IAM policies initially failed validation because actions were assigned to services that do not support them.    
Instead of granting broad permissions, policies were reviewed against AWS documentation and reduced to only the permissions actually required.    
This follows the Principle of Least Privilege (PoLP).

---

* Security Group Referencing

Instead of allowing traffic from an IP address, traffic is only allowed from resources that belong to the public security group.

```
security_groups = [
        aws_security_group.public_sg.id
]
```

Benefits:    
Prevents direct internet access      
Reduces attack surface    
Implements AWS security best practice    

---

* SSH Access

SSH (port 22) was intentionally left closed.   
For a production landing zone, with a security-first mindset, this environment is designed to be managed using AWS Systems Manager Session Manager rather than traditional SSH.

Benefits include:     
No exposed SSH endpoint    
No key-pair management     
Reduced brute-force attack surface    
Centralised session auditing    

---

* IAM Documentation Bucket

The IAM documentation S3 bucket is configured with read-only access where appropriate.   
Administrative permissions were intentionally avoided to demonstrate least privilege and secure documentation practices.

---

* CloudTrail Configuration

CloudTrail was configured with:    
Multi-region trail    
Logging enabled across all supported regions    
logging_type = "ALL"    
This ensures management events are captured regardless of where AWS resources are deployed.    

Benefits include:    
Improved incident response    
Better audit coverage    
Stronger forensic capability

---

* Terraform Validation Process

Every infrastructure change followed the same deployment workflow:

terraform fmt
terraform validate
terraform plan
terraform apply

This reduces deployment errors by validating syntax, formatting and planned infrastructure changes before provisioning resources.

---

* Security Principles Demonstrated

This project intentionally demonstrates secure Infrastructure-as-Code practices rather than simply deploying AWS resources.

Implemented principles include:    
Principle of Least Privilege    
Defence in Depth    
Secure by Default    
Infrastructure as Code     
Reproducible Deployments    
Explicit Dependency Management    
Security Group Referencing    
CloudTrail Audit Logging    
Modular Terraform Design    

---

* Key Engineering Decisions

Decision Reason:    
Explicit depends_on Prevent intermittent deployment timing issues
Security group references Restrict east-west traffic and avoid CIDR-based rules
No SSH Reduce attack surface using Session Manager
Read-only IAM documentation Demonstrate least privilege
Multi-region CloudTrail Capture activity across all AWS regions
ALB as only public endpoint Reduce exposed infrastructure
Terraform validation before apply Prevent deployment failures

---

* What I Learned

This project reinforced that Infrastructure-as-Code is not simply writing Terraform.

It involves:    
Understanding AWS service dependencies.    
Applying security-by-design principles.    
Diagnosing deployment issues methodically.    
Building infrastructure that is reproducible, auditable and maintainable.    
Making engineering decisions based on security and operational reliability rather than convenience.

Cloud engineering and security concepts reinforced:    
- Terraform state management
- AWS networking fundamentals
- Infrastructure validation before deployment
- Security-first cloud architecture
- Principle of Least Privilege
- Importance of audit logging
- Modular Terraform design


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

## Future Improvements

- Integrate Checkov into GitHub Actions
- Encrypt the S3 bucket with AWS KMS
- Store Terraform state remotely in S3 with DynamoDB locking
- Convert the project into reusable Terraform modules
- Deploy EC2 workloads into the private subnets
- Integrate CloudTrail logs with Microsoft Sentinel