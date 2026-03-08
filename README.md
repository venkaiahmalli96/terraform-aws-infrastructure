# Terraform AWS Infrastructure — VPC, EC2 & Security Group

A hands-on Terraform project that provisions a complete AWS network and compute environment from code in eu-west-1 (Ireland). One command to build everything, one command to destroy it cleanly.

Total cost: €0.00

---

## What I Built

- VPC with DNS hostnames enabled
- Internet Gateway attached to the VPC
- Public Subnet in eu-west-1a with auto-assign public IP
- Route Table with default route to the Internet Gateway
- Security Group allowing SSH (port 22) and HTTP (port 80)
- EC2 t2.micro instance on Amazon Linux 2023

---

## Project Files

| File | Description |
|---|---|
| main.tf | All AWS resources — VPC, subnet, IGW, route table, security group, EC2 |
| variables.tf | Input variables — region, AMI ID, instance type |
| outputs.tf | Displays EC2 public IP, VPC ID, instance ID after apply |

---

## Commands
```bash
terraform init
terraform plan
terraform apply
terraform destroy
```

---

## Configuration

| Setting | Value |
|---|---|
| Region | eu-west-1 (Europe — Ireland) |
| VPC CIDR | 10.0.0.0/16 |
| Subnet CIDR | 10.0.1.0/24 |
| Instance Type | t2.micro — Free Tier |
| AMI | Amazon Linux 2023 |
| Terraform Version | v1.14.6 |
| Total Cost | €0.00 |

---

## Author

**Venkaiah Malli**
AWS Certified Security Specialty | Solutions Architect | Cloud Practitioner
Dublin, Ireland
[github.com/venkaiahmalli96](https://github.com/venkaiahmalli96)

